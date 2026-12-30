package main

import (
	"context"
	"errors"
	"fmt"
	"strings"
	"time"

	"dagger/argocd/internal/dagger"
)

// CommitConfig commits configFile to <destinationPath>/<fileName> on
// <branchName> in <repository>. Optionally opens a pull request against
// <baseBranch> and optionally merges that PR.
//
// Returns a multi-line summary of what was committed / opened / merged.
//
// +cache="never"
func (m *Argocd) CommitConfig(
	ctx context.Context,
	// Rendered config file to commit
	configFile *dagger.File,
	// Repository in "owner/repo" format
	repository string,
	// GitHub token for git operations
	gitToken *dagger.Secret,
	// Branch to commit the file to
	// +optional
	// +default="main"
	branchName string,
	// Destination folder within the repository (without leading slash)
	// +optional
	// +default="argocd/clusters/"
	destinationPath string,
	// File name to write under destinationPath (used as the committed basename)
	// +optional
	// +default="cluster.yaml"
	fileName string,
	// Commit message
	// +optional
	// +default="Add Argo CD cluster registration"
	commitMessage string,
	// Open a pull request from branchName into baseBranch
	// +optional
	// +default=false
	createPR bool,
	// Base branch for the PR
	// +optional
	// +default="main"
	baseBranch string,
	// PR title (defaults to commitMessage when empty)
	// +optional
	prTitle string,
	// PR body
	// +optional
	prBody string,
	// Merge the PR after creation
	// +optional
	// +default=false
	mergePR bool,
	// Merge method: "squash", "merge", or "rebase"
	// +optional
	// +default="squash"
	mergeMethod string,
) (string, error) {
	if configFile == nil {
		return "", fmt.Errorf("config-file is required")
	}
	if fileName == "" {
		return "", fmt.Errorf("fileName is required")
	}

	fileToCommit := dag.Directory().
		WithFile(fileName, configFile).
		File(fileName)

	// Upstream git.AddFileToGithubBranch treats destinationPath as the full
	// repo-relative path (folder + filename). Join folder + fileName here so
	// callers can pass a folder via --destination-path and a basename via
	// --file-name (e.g. argocd/clusters/ + philly.yaml → argocd/clusters/philly.yaml).
	destFolder := strings.TrimSuffix(destinationPath, "/")
	fullDestPath := fileName
	if destFolder != "" {
		fullDestPath = destFolder + "/" + fileName
	}

	var results []string

	if branchName != baseBranch {
		if err := ensureBranch(ctx, repository, branchName, baseBranch, gitToken); err != nil {
			return "", err
		}
		results = append(results, fmt.Sprintf("Branch %s is there (from %s if it was new)", branchName, baseBranch))
	}

	commitSHA, err := dag.Git().AddFileToGitHubBranch(
		ctx,
		repository,
		branchName,
		commitMessage,
		gitToken,
		fileToCommit,
		fullDestPath,
	)
	if err != nil {
		if strings.Contains(errorText(err), "no changes to commit") {
			results = append(results, fmt.Sprintf("No changes to commit (file already up-to-date in %s on %s)", repository, branchName))
		} else {
			return "", fmt.Errorf("commit-config: %w", err)
		}
	} else {
		results = append(results, fmt.Sprintf("Committed %s to %s on %s (sha=%s)", fullDestPath, repository, branchName, commitSHA))
	}

	if !createPR {
		return strings.Join(results, "\n"), nil
	}

	if branchName == baseBranch {
		return "", fmt.Errorf("create-pr: branchName (%q) must differ from baseBranch (%q)", branchName, baseBranch)
	}

	if prTitle == "" {
		prTitle = commitMessage
	}

	prURL, err := dag.Git().CreateGitHubPullRequest(
		ctx,
		repository,
		branchName,
		prTitle,
		prBody,
		gitToken,
		dagger.GitCreateGitHubPullRequestOpts{BaseBranch: baseBranch},
	)
	if err != nil {
		return "", fmt.Errorf("create-pr: %w", err)
	}
	results = append(results, fmt.Sprintf("Opened PR: %s", prURL))

	if !mergePR {
		return strings.Join(results, "\n"), nil
	}

	merged, err := mergePullRequest(ctx, repository, branchName, mergeMethod, gitToken)
	if err != nil {
		return strings.Join(results, "\n"), err
	}
	results = append(results, merged)

	return strings.Join(results, "\n"), nil
}

// CommitFiles commits every file in sourceDir into <destinationFolder>
// on <branchName> in <repository> as a single commit / single push.
// Optionally opens a pull request against <baseBranch> and optionally
// merges it.
//
// Distinct from CommitConfig in two ways:
//
//  1. It accepts a Directory (multiple files), so e.g. cluster.yaml and
//     kubeconfig.yaml go into one commit.
//  2. destinationFolder is a folder (without filename); each file in
//     sourceDir is placed under that folder. Filenames in the source
//     directory are preserved verbatim.
//
// Returns a multi-line summary of what was committed / opened / merged.
//
// +cache="never"
func (m *Argocd) CommitFiles(
	ctx context.Context,
	// Source directory whose files (top level) should be committed
	sourceDir *dagger.Directory,
	// Repository in "owner/repo" format
	repository string,
	// GitHub token for git operations
	gitToken *dagger.Secret,
	// Branch to commit the files to
	// +optional
	// +default="main"
	branchName string,
	// Destination folder within the repository (without leading slash)
	// +optional
	// +default="argocd/clusters/"
	destinationFolder string,
	// Commit message
	// +optional
	// +default="Add Argo CD cluster registration"
	commitMessage string,
	// Open a pull request from branchName into baseBranch
	// +optional
	// +default=false
	createPR bool,
	// Base branch for the PR
	// +optional
	// +default="main"
	baseBranch string,
	// PR title (defaults to commitMessage when empty)
	// +optional
	prTitle string,
	// PR body
	// +optional
	prBody string,
	// Merge the PR after creation
	// +optional
	// +default=false
	mergePR bool,
	// Merge method: "squash", "merge", or "rebase"
	// +optional
	// +default="squash"
	mergeMethod string,
) (string, error) {
	if sourceDir == nil {
		return "", fmt.Errorf("source-dir is required")
	}

	destFolder := strings.TrimSuffix(destinationFolder, "/")
	if destFolder == "" {
		// Upstream AddFolderToGithubBranch joins workDir + "/" + dest, so an
		// empty dest would land at the repo root with a trailing slash.
		// Default to argocd/clusters/ to mirror the CommitConfig behavior.
		destFolder = "argocd/clusters"
	}

	var results []string

	if branchName != baseBranch {
		if err := ensureBranch(ctx, repository, branchName, baseBranch, gitToken); err != nil {
			return "", err
		}
		results = append(results, fmt.Sprintf("Branch %s is there (from %s if it was new)", branchName, baseBranch))
	}

	commitSHA, err := dag.Git().AddFolderToGitHubBranch(
		ctx,
		repository,
		branchName,
		commitMessage,
		gitToken,
		sourceDir,
		destFolder+"/",
	)
	if err != nil {
		if strings.Contains(errorText(err), "no changes to commit") {
			results = append(results, fmt.Sprintf("No changes to commit (files already up-to-date in %s on %s)", repository, branchName))
		} else {
			return "", fmt.Errorf("commit-files: %w", err)
		}
	} else {
		results = append(results, fmt.Sprintf("Committed files to %s/ in %s on %s (sha=%s)", destFolder, repository, branchName, commitSHA))
	}

	if !createPR {
		return strings.Join(results, "\n"), nil
	}

	if branchName == baseBranch {
		return "", fmt.Errorf("create-pr: branchName (%q) must differ from baseBranch (%q)", branchName, baseBranch)
	}

	if prTitle == "" {
		prTitle = commitMessage
	}

	prURL, err := dag.Git().CreateGitHubPullRequest(
		ctx,
		repository,
		branchName,
		prTitle,
		prBody,
		gitToken,
		dagger.GitCreateGitHubPullRequestOpts{BaseBranch: baseBranch},
	)
	if err != nil {
		// Tolerate "already exists" — the Backstage scaffolder typically
		// opens the PR before the worker fires, so a second open attempt
		// is expected.
		if strings.Contains(errorText(err), "already exists") {
			results = append(results, fmt.Sprintf("PR for %s → %s already exists", branchName, baseBranch))
		} else {
			return "", fmt.Errorf("create-pr: %w", err)
		}
	} else {
		results = append(results, fmt.Sprintf("Opened PR: %s", prURL))
	}

	if !mergePR {
		return strings.Join(results, "\n"), nil
	}

	merged, err := mergePullRequest(ctx, repository, branchName, mergeMethod, gitToken)
	if err != nil {
		return strings.Join(results, "\n"), err
	}
	results = append(results, merged)

	return strings.Join(results, "\n"), nil
}

// ensureBranch creates a branch unless it exists. An existing one is kept: the
// Backstage scaffolder may have opened it with commits of its own (#156).
func ensureBranch(ctx context.Context, repository, branchName, baseBranch string, gitToken *dagger.Secret) error {
	_, err := dag.Git().CreateGitHubBranch(ctx, repository, branchName, gitToken,
		dagger.GitCreateGitHubBranchOpts{BaseBranch: baseBranch, IfExists: "keep"})
	if err != nil {
		return fmt.Errorf("ensure-branch: %w", err)
	}
	return nil
}

// mergePullRequest merges the open pull request of a branch and deletes the
// branch. It goes by the branch, because the URL is unknown if somebody else
// opened the pull request.
func mergePullRequest(ctx context.Context, repository, branchName, mergeMethod string, gitToken *dagger.Secret) (string, error) {
	method := strings.ToLower(strings.TrimSpace(mergeMethod))
	switch method {
	case "squash", "merge", "rebase":
	default:
		return "", fmt.Errorf("merge-pr: unknown mergeMethod %q (use squash|merge|rebase)", mergeMethod)
	}

	output, err := dag.Container().
		From("cgr.dev/chainguard/wolfi-base:latest").
		WithExec([]string{"apk", "add", "--no-cache", "github-cli"}).
		WithSecretVariable("GH_TOKEN", gitToken).
		// The same branch name can have another pull request later.
		WithEnvVariable("CACHE_BUSTER", time.Now().UTC().Format(time.RFC3339Nano)).
		WithExec([]string{
			"gh", "pr", "merge", branchName, "--repo", repository,
			"--" + method,
			"--delete-branch",
		}).
		Stdout(ctx)
	if err != nil {
		return "", fmt.Errorf("merge-pr: %w", err)
	}
	return fmt.Sprintf("Merged PR (%s):\n%s", method, strings.TrimSpace(output)), nil
}

// errorText returns an error with the output of the command that failed. The
// error itself may only name the exit code.
func errorText(err error) string {
	var exec *dagger.ExecError
	if errors.As(err, &exec) {
		return err.Error() + "\n" + exec.Stdout + "\n" + exec.Stderr
	}
	return err.Error()
}
