package main

import (
	"dagger/vmtemplate/internal/dagger"
	"fmt"
)

// CloneGitRepository clones a repository and returns its content.
//
// +cache="session"
func (m *Vmtemplate) CloneGitRepository(
	// Source code management (SCM) version to use
	// +optional
	// +default="github"
	scm string,
	repository string,
	token *dagger.Secret) (*dagger.Directory, error) {

	switch scm {
	case "github":
		return dag.Git().CloneGitHub(repository, token), nil

	default:
		return nil, fmt.Errorf("unsupported git type: %s", scm)
	}
}
