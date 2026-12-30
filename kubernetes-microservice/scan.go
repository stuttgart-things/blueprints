package main

import (
	"context"
	"dagger/kubernetes-microservice/internal/dagger"
)

// ScanImage scans an image in a registry and returns the report of trivy.
//
// +cache="session"
func (m *KubernetesMicroservice) ScanImage(
	ctx context.Context,
	imageRef string, // Fully qualified image reference (e.g., "ttl.sh/my-repo:1.0.0")
	// +optional
	registryUser *dagger.Secret,
	// +optional
	registryPassword *dagger.Secret,
	// +optional
	// +default="HIGH,CRITICAL"
	severity string,
	// renovate: datasource=docker depName=ghcr.io/aquasecurity/trivy
	// +optional
	// +default="0.77.0"
	trivyVersion string,
) *dagger.File {
	return dag.
		Trivy().
		ScanImage(
			imageRef,
			dagger.TrivyScanImageOpts{
				RegistryUser:     registryUser,
				RegistryPassword: registryPassword,
				Severity:         severity,
				TrivyVersion:     trivyVersion,
			},
		)
}

// ScanFilesystem scans a directory and returns the report of trivy.
//
// +cache="session"
func (m *KubernetesMicroservice) ScanFilesystem(
	ctx context.Context,
	src *dagger.Directory,
	// +optional
	// +default="HIGH,CRITICAL"
	severity string,
	// renovate: datasource=docker depName=ghcr.io/aquasecurity/trivy
	// +optional
	// +default="0.77.0"
	trivyVersion string,
) *dagger.File {
	return dag.
		Trivy().
		ScanFilesystem(
			src,
			dagger.TrivyScanFilesystemOpts{
				Severity:     severity,
				TrivyVersion: trivyVersion,
			},
		)
}
