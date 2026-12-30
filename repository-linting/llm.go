package main

import (
	"context"
	"encoding/json"
	"fmt"
	"strings"
)

// ask sends content to the model and returns its reply.
func ask(ctx context.Context, model, instructions, content string) (string, error) {
	reply, err := dag.LLM().
		WithModel(model).
		WithSystemPrompt(instructions).
		WithPrompt(content).
		Loop().
		LastReply(ctx)
	if err != nil {
		return "", err
	}

	if strings.TrimSpace(reply) == "" {
		return "", fmt.Errorf("model %q sent an empty reply", model)
	}

	return reply, nil
}

// askForIssue is ask for the title and the body of a GitHub issue.
func askForIssue(ctx context.Context, model, instructions, content string) (title, body string, err error) {
	reply, err := ask(ctx, model, instructions+`
		Reply with one JSON object and nothing else: {"title": "...", "body": "..."}
	`, content)
	if err != nil {
		return "", "", err
	}

	return parseIssue(reply)
}

// parseIssue reads the JSON object in a reply. Models like to put a code fence
// or a sentence around it, so everything outside the braces is ignored.
func parseIssue(reply string) (title, body string, err error) {
	start, end := strings.Index(reply, "{"), strings.LastIndex(reply, "}")
	if start < 0 || end < start {
		return "", "", fmt.Errorf("no JSON object in the reply of the model: %s", reply)
	}

	var issue struct {
		Title string `json:"title"`
		Body  string `json:"body"`
	}
	if err := json.Unmarshal([]byte(reply[start:end+1]), &issue); err != nil {
		return "", "", fmt.Errorf("invalid JSON in the reply of the model: %w: %s", err, reply)
	}

	if issue.Title == "" || issue.Body == "" {
		return "", "", fmt.Errorf("title or body is missing in the reply of the model: %s", reply)
	}

	return issue.Title, issue.Body, nil
}
