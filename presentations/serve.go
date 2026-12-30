package main

import (
	"context"
	"dagger/presentations/internal/dagger"
	"fmt"
	"strconv"
)

// hugoVersion is a tag of ghcr.io/gohugoio/hugo without the leading v.
//
// renovate: datasource=github-releases depName=gohugoio/hugo extractVersion=^v(?<version>.*)$
const hugoVersion = "0.173.1"

// Serve runs the Hugo development server for a presentation. The content has to
// include the hugo.toml.

func (m *Presentations) Serve(
	ctx context.Context,
	content *dagger.Directory,
	// The project name
	// +optional
	// +default="hugo"
	name string,
	// The base url to use
	// +optional
	// +default="0.0.0.0"
	baseURL string,
	// The Port to use
	// +optional
	// +default="1313"
	port string,
	// The Theme to use
	// +optional
	// +default="github.com/joshed-io/reveal-hugo"
	theme string,
) (*dagger.Service, error) {
	portNumber, err := strconv.Atoi(port)
	if err != nil {
		return nil, fmt.Errorf("invalid port %q: %w", port, err)
	}

	// The hugo module also patches the theme for the current version of Hugo.
	site := dag.Hugo(dagger.HugoOpts{HugoVersion: hugoVersion}).
		InitSite(name, content.File("hugo.toml"), content, dagger.HugoInitSiteOpts{Theme: theme})

	// Not Serve of the hugo module: it also binds to baseURL.
	return dag.Container().
		From("ghcr.io/gohugoio/hugo:v"+hugoVersion).
		WithUser("root").
		WithDirectory("/src", site).
		WithWorkdir("/src").
		WithExposedPort(portNumber).
		AsService(dagger.ContainerAsServiceOpts{
			Args: []string{"hugo", "server", "--bind", "0.0.0.0", "--baseURL", baseURL, "--port", port},
		}), nil
}
