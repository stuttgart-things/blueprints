package main

import (
	"errors"
	"strconv"
	"time"

	"dagger/flux/internal/dagger"
)

// kubectlImage brings kubectl, the same image as in the kubernetes module.
//
// renovate: datasource=docker depName=alpine/k8s
const kubectlImage = "alpine/k8s:1.36.8"

// clusterContainer returns a container with the kubeconfig mounted, for
// anything that reads or changes the cluster (flux CLI, kubectl).
//
// It carries a per-call CACHEBUST: the cluster state is not an input Dagger
// can see, so an exec with unchanged arguments is otherwise served from cache
// and never reaches the cluster. A bootstrap against a rebuilt or emptied
// cluster then reports every phase green and installs nothing (#182).
//
// The stamp only helps if the function body runs at all: Dagger also caches
// a module function call by its arguments. Every exported function that
// reads or changes the cluster (or commits to git) is therefore marked
// +cache="never".
func clusterContainer(image string, kubeConfig *dagger.Secret) *dagger.Container {
	return dag.Container().
		From(image).
		WithMountedSecret("/tmp/kubeconfig", kubeConfig, dagger.ContainerWithMountedSecretOpts{
			Mode: 0444,
		}).
		WithEnvVariable("KUBECONFIG", "/tmp/kubeconfig").
		WithEnvVariable("CACHEBUST", runStamp())
}

// runStamp returns a value unique to this call. See clusterContainer.
func runStamp() string {
	return strconv.FormatInt(time.Now().UnixNano(), 10)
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

// parseTimeout parses a Go duration string (e.g. "5m", "300s") and returns the
// equivalent number of seconds. Falls back to 300 on error.
func parseTimeout(timeout string) int {
	d, err := time.ParseDuration(timeout)
	if err != nil {
		return 300
	}
	return int(d.Seconds())
}
