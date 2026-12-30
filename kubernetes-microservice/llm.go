package main

import (
	"context"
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

// section formats one part of a message to the model.
func section(title, content string) string {
	return fmt.Sprintf("## %s\n\n%s\n\n", title, content)
}
