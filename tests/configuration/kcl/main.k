name = option("name") or "demo"
items = [{
    apiVersion = "kustomize.toolkit.fluxcd.io/v1"
    kind = "Kustomization"
    metadata.name = name
}]
