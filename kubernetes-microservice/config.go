package main

import (
	"context"
	"dagger/kubernetes-microservice/internal/dagger"
	"encoding/json"
	"fmt"
	"strings"
)

// Config asks a model which resources of the cluster answer a question, reads them
// and returns the answer.
//
// +cache="session"
func (m *KubernetesMicroservice) Config(
	ctx context.Context,
	// The scope/prompt that defines what cluster information to gather
	promptScope string,
	kubeConfig *dagger.Secret,
	// +optional
	// +default="claude-sonnet-5-6"
	model string,
	// +optional
	namespace string,
	// +optional
	// +default="cluster-analysis.yaml"
	outputFile string,
	// +optional
	// Additional context file (e.g., helmfile, manifest) to validate against cluster state
	contextFile *dagger.File,
) (*dagger.File, error) {

	// Read context file if provided
	var contextContent string
	if contextFile != nil {
		var err error
		contextContent, err = contextFile.Contents(ctx)
		if err != nil {
			return nil, fmt.Errorf("failed to read context file: %w", err)
		}
	}

	// Step 1: Use AI to determine what kubectl commands to run based on the user's request
	request := section("User's request", promptScope) +
		section("Namespace filter", namespace)
	if contextContent != "" {
		request += section("Context file", contextContent)
	}

	commandsJSON, err := ask(ctx, model, `
			You are a Kubernetes expert. Based on the user's request, determine what kubectl commands to run to gather the necessary cluster information.

			The message has the user's request, a namespace filter (if empty, consider cluster-wide resources) and sometimes a context file.

			Examples of what users might ask:
			- "which cluster issuer is installed" -> check clusterissuers (cluster-wide resource, namespace: "")
			- "what databases are running in default namespace" -> check statefulsets, deployments (namespace: "default")
			- "show me all ingress configurations across the cluster" -> check ingress resources (namespace: "ALL")
			- "what storage classes exist" -> check storageclasses (cluster-wide resource, namespace: "")
			- "list all nodes" -> check nodes (cluster-wide resource, namespace: "")
			- "show all pods in the entire cluster" -> check pods (namespace: "ALL")
			- "what's running everywhere" -> check deployments, pods, services (namespace: "ALL")
			- "get all ingress resources and the used issuers" -> check ingress (namespace: "ALL"), clusterissuers (namespace: ""), issuers (namespace: "ALL")
			- "find pods with ingress in the name" -> check pods (namespace: "ALL", additionalCommand: "grep ingress")

			When a context file is provided:
			- Analyze the context file to identify what cluster resources need to be queried
			- For helmfile/manifest validation: check referenced resources like storageclasses, clusterissuers, ingressclasses, ingress domains
			- Extract specific values from context file that need cluster validation (e.g., domain names, storage class names, issuer names)

			Reply with a JSON array of kubectl command objects. Each object should have:
			{
				"operation": "get",
				"resourceKind": "resource-type",
				"namespace": "namespace-name, empty for cluster-wide resources, or 'ALL' for all namespaces",
				"description": "why this resource is being queried",
				"additionalCommand": "optional shell command to filter/process output (e.g., 'grep ingress', 'wc -l' to count)"
			}

			IMPORTANT:
			- DO NOT use 'grep Running' to filter pods by status
			- Leave additionalCommand empty for pod queries - the analysis LLM will count and filter as needed
			- Only use additionalCommand for genuine text filtering needs (e.g., 'grep ingress' to find names containing 'ingress')

			Cluster-wide resources (no namespace): nodes, clusterroles, clusterrolebindings, clusterissuers, storageclasses, ingressclasses, persistentvolumes, customresourcedefinitions, namespaces
			Namespace-scoped resources: pods, services, deployments, statefulsets, ingress, configmaps, secrets, pvc, certificates, issuers, etc.

			Namespace handling:
			- If namespace parameter is provided and resource is namespace-scoped: use that specific namespace
			- If resource is cluster-wide: use empty string "" for namespace
			- If user wants to see namespace-scoped resources across ALL namespaces: use "ALL" for namespace

			Return ONLY the valid JSON array, no additional text or markdown formatting.
			Example outputs:
			[
				{"operation": "get", "resourceKind": "clusterissuers", "namespace": "", "description": "check for cert-manager cluster issuers"},
				{"operation": "get", "resourceKind": "storageclasses", "namespace": "", "description": "check available storage classes"}
			]
			OR
			[
				{"operation": "get", "resourceKind": "deployments", "namespace": "default", "description": "check deployments in default namespace"},
				{"operation": "get", "resourceKind": "services", "namespace": "default", "description": "check services in default namespace"}
			]
			OR
			[
				{"operation": "get", "resourceKind": "pods", "namespace": "ALL", "description": "list all pods across all namespaces"},
				{"operation": "get", "resourceKind": "ingress", "namespace": "ALL", "description": "check ingress across all namespaces"}
			]
			OR (with filtering)
			[
				{"operation": "get", "resourceKind": "pods", "namespace": "ALL", "description": "find pods with 'ingress' in the name", "additionalCommand": "grep ingress"},
				{"operation": "get", "resourceKind": "ingress", "namespace": "ALL", "description": "get all ingress resources"},
				{"operation": "get", "resourceKind": "clusterissuers", "namespace": "", "description": "get cluster-wide issuers"},
				{"operation": "get", "resourceKind": "issuers", "namespace": "ALL", "description": "get namespace-scoped issuers"}
			]
		`, request)
	if err != nil {
		return nil, fmt.Errorf("failed to plan the kubectl commands: %w", err)
	}

	// Step 2: Parse the JSON plan and execute kubectl commands dynamically
	type KubectlCommand struct {
		Operation         string `json:"operation"`
		ResourceKind      string `json:"resourceKind"`
		Namespace         string `json:"namespace"`
		Description       string `json:"description"`
		AdditionalCommand string `json:"additionalCommand,omitempty"`
	}

	// Clean the JSON response - remove markdown code fences if present
	cleanJSON := strings.TrimSpace(commandsJSON)
	// Remove ```json and ``` markers
	if strings.HasPrefix(cleanJSON, "```json") {
		cleanJSON = strings.TrimPrefix(cleanJSON, "```json")
		cleanJSON = strings.TrimSpace(cleanJSON)
	} else if strings.HasPrefix(cleanJSON, "```") {
		cleanJSON = strings.TrimPrefix(cleanJSON, "```")
		cleanJSON = strings.TrimSpace(cleanJSON)
	}
	if strings.HasSuffix(cleanJSON, "```") {
		cleanJSON = strings.TrimSuffix(cleanJSON, "```")
		cleanJSON = strings.TrimSpace(cleanJSON)
	}

	var commands []KubectlCommand
	err = json.Unmarshal([]byte(cleanJSON), &commands)
	if err != nil {
		return nil, fmt.Errorf("failed to parse kubectl commands plan: %w\nRaw response: %s\nCleaned JSON: %s", err, commandsJSON, cleanJSON)
	}

	// Execute each planned kubectl command and collect results
	clusterData := request + section("Planned queries", cleanJSON)

	// Loop through each planned command and execute it
	for _, cmd := range commands {
		result, err := dag.Kubernetes().Command(
			ctx,
			dagger.KubernetesCommandOpts{
				Operation:         cmd.Operation,
				ResourceKind:      cmd.ResourceKind,
				Namespace:         cmd.Namespace,
				KubeConfig:        kubeConfig,
				AdditionalCommand: cmd.AdditionalCommand,
			},
		)

		// Store the result even if there's an error (will be empty or error message)
		if err != nil {
			result = fmt.Sprintf("Error querying %s: %v", cmd.ResourceKind, err)
		}

		clusterData += section(fmt.Sprintf("Result for %s (%s)", cmd.ResourceKind, cmd.Description), result)
	}

	// Step 3: Use AI to analyze the gathered information and generate configuration
	configuration, err := ask(ctx, model, `
You are a Kubernetes configuration expert.

The message has the user's request, a namespace filter (if empty, cluster-wide query), sometimes a context file, the planned queries and their results from the cluster.

Analyze the query results and answer the user's question.

Provide:
- Direct answer with specific counts/details from the data
- Summary of resources found
- Important status observations
- YAML configuration if requested

When a context file is provided:
- Validate values in the context file against actual cluster resources
- Check if referenced resources exist (e.g., storageClass, clusterIssuer, ingressClass)
- Verify domain names match existing ingress resources
- Highlight any mismatches or missing resources
- Suggest corrections with actual cluster values

Be concise and data-driven.
`, clusterData)
	if err != nil {
		return nil, fmt.Errorf("failed to analyze the query results: %w", err)
	}

	// Return as a file
	return dag.Directory().
		WithNewFile(outputFile, configuration).
		File(outputFile), nil
}
