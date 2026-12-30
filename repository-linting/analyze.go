package main

import (
	"context"
	"dagger/repository-linting/internal/dagger"
)

// ANALYZE A LINTING REPORT FILE WITH AI AND CREATE A GITHUB ISSUE
//
// +cache="never"
func (m *RepositoryLinting) AnalyzeReportAndCreateIssue(
	ctx context.Context,
	reportFile *dagger.File,
	// GitHub configuration
	repository string,
	// Ref/Branch to checkout - If not specified, defaults to "main"
	// +optional
	// +default="main"
	ref string,
	token *dagger.Secret,
	// +optional
	label string,
	// +optional
	assignees []string,
	model string,
) (string, error) {

	// READ THE REPORT CONTENTS
	reportContent, err := reportFile.Contents(ctx)
	if err != nil {
		return "", err
	}

	// GET THE AI-GENERATED TITLE AND BODY
	title, body, err := askForIssue(ctx, model, `
		You are an expert code reviewer.
		Analyze the linting report in the message and write a GitHub issue about it.

		The title summarizes the main concern (max 80 characters).
		The body uses markdown formatting and has:
		- Summary of findings
		- Critical issues (if any)
		- Improvement suggestions
		- Action items
	`, reportContent)
	if err != nil {
		return "", err
	}

	issueURL, err := m.CreateGithubIssue(
		ctx,
		repository,
		ref,
		title,
		body,
		label,
		assignees,
		token,
	)

	if err != nil {
		return "", err
	}

	return issueURL, nil
}

// ANALYZE A LINTING REPORT FILE WITH AI AND RETURN A TEXT FILE WITH THE ANALYSIS
//
// +cache="session"
func (m *RepositoryLinting) AnalyzeReport(
	ctx context.Context,
	reportFile *dagger.File,
	// +optional
	// +default="ai-analysis.txt"
	outputFile string,
	model string,
) (*dagger.File, error) {

	// READ THE REPORT CONTENTS
	reportContent, err := reportFile.Contents(ctx)
	if err != nil {
		return nil, err
	}

	// GET THE ANALYSIS RESULT
	analysis, err := ask(ctx, model, `
		You are an expert code reviewer.
		Analyze the linting report in the message and summarize the most important findings, improvement suggestions, and any critical issues.
		Be concise and actionable.
	`, reportContent)
	if err != nil {
		return nil, err
	}

	// RETURN AS A NEW FILE
	return dag.Directory().
		WithNewFile(outputFile, analysis).
		File(outputFile), nil
}
