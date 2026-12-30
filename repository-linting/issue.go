package main

import (
	"context"
	"dagger/repository-linting/internal/dagger"
)

// CREATE A GITHUB ISSUE WITH AI-ENHANCED FORMATTING
//
// +cache="never"
func (m *RepositoryLinting) CreateIssue(
	ctx context.Context,
	// User's issue description
	content string,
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

	// GET THE AI-GENERATED TITLE AND BODY
	title, body, err := askForIssue(ctx, model, `
		You are a GitHub expert specializing in creating well-structured and professional issues.

		Take the user's issue description in the message and transform it into a polished GitHub issue.

		The title is clear and concise (max 80 characters) and captures the essence.
		The body is detailed and well-formatted, with:
		- Clear problem statement or feature request
		- Context and background (if provided)
		- Expected behavior vs actual behavior (for bugs)
		- Proposed solution or requirements (if applicable)
		- Additional notes or considerations
		- Actionable next steps

		Use proper markdown formatting including:
		- Headers (##) for sections
		- Code blocks with syntax highlighting where appropriate
		- Lists for clarity
		- Bold/italic for emphasis
		- Checkboxes for action items

		Make it professional, clear, and easy to understand.
	`, content)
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
