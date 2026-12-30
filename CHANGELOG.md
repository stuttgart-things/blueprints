# [4.0.0](https://github.com/stuttgart-things/blueprints/compare/v3.12.5...v4.0.0) (2026-12-30)


* feat!: prepare for Dagger 1.0 ([#245](https://github.com/stuttgart-things/blueprints/issues/245)) ([210da18](https://github.com/stuttgart-things/blueprints/commit/210da18688706a9cc2d04a0630cf99696103b6d7))
* feat(argocd,flux)!: migrate to Dagger 1.0 ([#251](https://github.com/stuttgart-things/blueprints/issues/251)) ([34e1ded](https://github.com/stuttgart-things/blueprints/commit/34e1dedac9538741f81c3ae9f4e7aa1e0112cde7))
* feat(configuration)!: migrate to Dagger 1.0 ([#248](https://github.com/stuttgart-things/blueprints/issues/248)) ([b67ed12](https://github.com/stuttgart-things/blueprints/commit/b67ed121c9e9b256024c191ab66ec32a0843849a))
* feat(helm)!: migrate to Dagger 1.0 ([#246](https://github.com/stuttgart-things/blueprints/issues/246)) ([253158f](https://github.com/stuttgart-things/blueprints/commit/253158fe651376a1d999de5b60c3ea7fb5bcbd3b))
* feat(kubernetes-deployment,go-microservice,crossplane-configuration,presentations)!: migrate to Dagger 1.0 ([#249](https://github.com/stuttgart-things/blueprints/issues/249)) ([2761c41](https://github.com/stuttgart-things/blueprints/commit/2761c410c0b82898d5f8ad8bb68c94be453c35bd))
* feat(repository-linting,kubernetes-microservice)!: migrate to Dagger 1.0 ([#250](https://github.com/stuttgart-things/blueprints/issues/250)) ([8c38a17](https://github.com/stuttgart-things/blueprints/commit/8c38a171690c2f1eb23842f2fcbdd9b20b2102c3))
* feat(vm)!: migrate to Dagger 1.0 ([#252](https://github.com/stuttgart-things/blueprints/issues/252)) ([9fa9042](https://github.com/stuttgart-things/blueprints/commit/9fa904294fb3d5346f56bb61d2e2b741abf8e216))
* feat(vmtemplate)!: migrate to Dagger 1.0 ([#253](https://github.com/stuttgart-things/blueprints/issues/253)) ([bd99157](https://github.com/stuttgart-things/blueprints/commit/bd991576f7c732fa035d57fe43d4c93b9b3caa27))


### Features

* **secrets:** migrate to Dagger 1.0 ([#247](https://github.com/stuttgart-things/blueprints/issues/247)) ([0790de6](https://github.com/stuttgart-things/blueprints/commit/0790de6916d391fd3e465456cfdf35dbd9491807))


### BREAKING CHANGES

* vmtemplate needs Dagger 1.0 or later.

Co-authored-by: Claude Opus 5.6 <noreply@anthropic.com>
* vm needs Dagger 1.0 or later. bake-local-by-profile takes
--profile-file instead of --profile.

Co-authored-by: Claude Opus 5.6 <noreply@anthropic.com>
* the modules need Dagger 1.0. A failed kubectl call now fails
the function, before it could end as a success.

Co-authored-by: Claude Opus 5.6 <noreply@anthropic.com>
* the modules need Dagger 1.0. validate-multiple-technologies
fails if one of the enabled linters cannot run, also with --fail-on none.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* chore: remove image digests of test runs from the lock file

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* chore: remove image digests of test runs from the lock file

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* chore(kubernetes-microservice): regenerate

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* the modules need Dagger 1.0. Failed kubectl calls now fail the
function. presentations serve refuses an invalid port and a hugo.toml with
languageCode, rename the key to locale.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* docs(presentations): remove a flag that serve does not have

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* the module needs a Dagger 1.0 CLI and engine.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* feat(configuration): migrate to Dagger 1.0

Uses git, kcl, kubernetes and templating of stuttgart-things/dagger v1.0.0.
No function or parameter changes. Functions that commit, apply or read a URL
run on every call instead of being answered from the cache.
* the module needs a Dagger 1.0 CLI and engine.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* **secrets:** the module needs a Dagger 1.0 CLI and engine.

Co-authored-by: Claude Opus 5.6 <noreply@anthropic.com>
* the module needs a Dagger 1.0 CLI and engine.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* feat: replace dag.Env, which Dagger 1.0 no longer has

The AI functions send one message and read the reply.
* repository-linting no longer has auto-fix-secrets.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* test(kubernetes-microservice): look for the error of kubectl itself

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* chore: remove the lockfile of a test run

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* repository-linting no longer has auto-fix-secrets.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* test(kubernetes-microservice): look for the error of kubectl itself

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

* chore: remove the lockfile of a test run

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

## [3.12.5](https://github.com/stuttgart-things/blueprints/compare/v3.12.4...v3.12.5) (2026-11-30)


### Bug Fixes

* dagger modules v0.142.1, drop otel/log v0.16.0 replaces ([#240](https://github.com/stuttgart-things/blueprints/issues/240)) ([11e01b6](https://github.com/stuttgart-things/blueprints/commit/11e01b65e05650aff12023a95798f97e16d8a806)), closes [stuttgart-things/dagger#442](https://github.com/stuttgart-things/dagger/issues/442)

## [3.12.4](https://github.com/stuttgart-things/blueprints/compare/v3.12.3...v3.12.4) (2026-11-25)


### Bug Fixes

* **deps:** align all stuttgart-things/dagger module pins at v0.141.3 ([#238](https://github.com/stuttgart-things/blueprints/issues/238)) ([94a96bb](https://github.com/stuttgart-things/blueprints/commit/94a96bbbaf09a46dfc5819b8bf4d5d3af35dfa59)), closes [#235](https://github.com/stuttgart-things/blueprints/issues/235)

## [3.12.3](https://github.com/stuttgart-things/blueprints/compare/v3.12.2...v3.12.3) (2026-11-25)


### Bug Fixes

* **helm:** rename module to helm-blueprint so it loads again ([#237](https://github.com/stuttgart-things/blueprints/issues/237)) ([166f6ab](https://github.com/stuttgart-things/blueprints/commit/166f6abae2e8a6ce33fe9eb576066c19746b99f9)), closes [#235](https://github.com/stuttgart-things/blueprints/issues/235)

## [3.12.2](https://github.com/stuttgart-things/blueprints/compare/v3.12.1...v3.12.2) (2026-11-17)


### Bug Fixes

* **vm:** bump ansible module to v0.139.2 (engineVersion v0.21.9 again) ([#234](https://github.com/stuttgart-things/blueprints/issues/234)) ([15f5780](https://github.com/stuttgart-things/blueprints/commit/15f5780052f813f57963b611bf34234b743efc8e)), closes [stuttgart-things/stuttgart-things#4681](https://github.com/stuttgart-things/stuttgart-things/issues/4681)

## [3.12.1](https://github.com/stuttgart-things/blueprints/compare/v3.12.0...v3.12.1) (2026-11-17)


### Bug Fixes

* **vm:** bump ansible module to v0.139.1 (Vault env inline, no vault module load) ([#233](https://github.com/stuttgart-things/blueprints/issues/233)) ([c12a19a](https://github.com/stuttgart-things/blueprints/commit/c12a19ae6f3b2f899e7ca9179619e3e651708301)), closes [stuttgart-things/dagger#432](https://github.com/stuttgart-things/dagger/issues/432) [stuttgart-things/stuttgart-things#4681](https://github.com/stuttgart-things/stuttgart-things/issues/4681)

# [3.12.0](https://github.com/stuttgart-things/blueprints/compare/v3.11.1...v3.12.0) (2026-11-16)


### Features

* **vm:** --terraform-resolv-conf for the Terraform apply/destroy and output read ([#231](https://github.com/stuttgart-things/blueprints/issues/231)) ([e92e68c](https://github.com/stuttgart-things/blueprints/commit/e92e68c040dc889eb9a55017d67a22776af5618b)), closes [stuttgart-things/stuttgart-things#4681](https://github.com/stuttgart-things/stuttgart-things/issues/4681)

## [3.11.1](https://github.com/stuttgart-things/blueprints/compare/v3.11.0...v3.11.1) (2026-10-07)


### Bug Fixes

* bump dagger helm/crossplane/hugo to v0.137.3 (random secret names) ([#227](https://github.com/stuttgart-things/blueprints/issues/227)) ([bebc3df](https://github.com/stuttgart-things/blueprints/commit/bebc3df9b9ef1e3b353656d99cd88f335a4ffa03)), closes [stuttgart-things/dagger#417](https://github.com/stuttgart-things/dagger/issues/417)

# [3.11.0](https://github.com/stuttgart-things/blueprints/compare/v3.10.4...v3.11.0) (2026-10-07)


### Features

* **secrets:** create-kubernetes-secret yields Secrets Flux can apply (dagger sops v0.137.0) ([#226](https://github.com/stuttgart-things/blueprints/issues/226)) ([f242fb2](https://github.com/stuttgart-things/blueprints/commit/f242fb23b321404475b84c92a7caa8516fb4587e)), closes [stuttgart-things/dagger#407](https://github.com/stuttgart-things/dagger/issues/407)

## [3.10.4](https://github.com/stuttgart-things/blueprints/compare/v3.10.3...v3.10.4) (2026-10-07)


### Bug Fixes

* bump dagger helm/crossplane/hugo to v0.136.2 (credential leak fix) ([#223](https://github.com/stuttgart-things/blueprints/issues/223)) ([d2a6bda](https://github.com/stuttgart-things/blueprints/commit/d2a6bdab558d2480b8dcdf575f1108b8ec781dbe)), closes [stuttgart-things/dagger#403](https://github.com/stuttgart-things/dagger/issues/403)

## [3.10.3](https://github.com/stuttgart-things/blueprints/compare/v3.10.2...v3.10.3) (2026-10-07)


### Bug Fixes

* **deps:** update module filippo.io/age to v1.3.2 ([#205](https://github.com/stuttgart-things/blueprints/issues/205)) ([0a8c04f](https://github.com/stuttgart-things/blueprints/commit/0a8c04f03c96ab74d881195e51c4ed1bad378bb9))

## [3.10.2](https://github.com/stuttgart-things/blueprints/compare/v3.10.1...v3.10.2) (2026-10-07)


### Bug Fixes

* **flux:** mark cluster and git functions +cache="never" ([#222](https://github.com/stuttgart-things/blueprints/issues/222)) ([8e94aa6](https://github.com/stuttgart-things/blueprints/commit/8e94aa68e9f102a8d6f6fff209070a0e7739e903)), closes [#182](https://github.com/stuttgart-things/blueprints/issues/182) [#221](https://github.com/stuttgart-things/blueprints/issues/221) [#182](https://github.com/stuttgart-things/blueprints/issues/182)

## [3.10.1](https://github.com/stuttgart-things/blueprints/compare/v3.10.0...v3.10.1) (2026-10-07)


### Bug Fixes

* **flux:** never serve cluster operations from the Dagger cache ([#182](https://github.com/stuttgart-things/blueprints/issues/182)) ([#221](https://github.com/stuttgart-things/blueprints/issues/221)) ([6b99087](https://github.com/stuttgart-things/blueprints/commit/6b990878c89f6dd950f31f9139ea290fc76cded6))
* Go 1.27.1 build defaults, templating without golang:1.22, go.mod 1.26.7 (stuttgart-things/dagger[#400](https://github.com/stuttgart-things/blueprints/issues/400)) ([#219](https://github.com/stuttgart-things/blueprints/issues/219)) ([36b1631](https://github.com/stuttgart-things/blueprints/commit/36b1631af763b170326cf5d5982dc4f60e70a7d8))
* **vm:** --cache-buster also re-runs the playbook, not only the requirements render ([#199](https://github.com/stuttgart-things/blueprints/issues/199)) ([#220](https://github.com/stuttgart-things/blueprints/issues/220)) ([ed10ccc](https://github.com/stuttgart-things/blueprints/commit/ed10ccccfbe4c3c0f61723247b52a77b82bb8af6))
* **vm:** pass --parameters-file as one JSON extra-vars object ([#217](https://github.com/stuttgart-things/blueprints/issues/217)) ([#218](https://github.com/stuttgart-things/blueprints/issues/218)) ([2bfb825](https://github.com/stuttgart-things/blueprints/commit/2bfb825e77c470316d553ca6620a6bbd079944f6))

# [3.10.0](https://github.com/stuttgart-things/blueprints/compare/v3.9.0...v3.10.0) (2026-10-05)


### Features

* **flux:** render-cluster-apps -- optionally generate the kustomization.yaml wiring (spec.wiring) ([#215](https://github.com/stuttgart-things/blueprints/issues/215)) ([#216](https://github.com/stuttgart-things/blueprints/issues/216)) ([2980b0a](https://github.com/stuttgart-things/blueprints/commit/2980b0a7d75355ed7d2c257cc48b02f438e24fd3))

# [3.9.0](https://github.com/stuttgart-things/blueprints/compare/v3.8.0...v3.9.0) (2026-10-05)


### Features

* **flux:** render-cluster-apps marks secret-keyword lines with pragma: allowlist secret ([#214](https://github.com/stuttgart-things/blueprints/issues/214)) ([3aacb9a](https://github.com/stuttgart-things/blueprints/commit/3aacb9a28ac67d8a61f931b6cf87a60e3fde86d5)), closes [stuttgart-things/harvester#364](https://github.com/stuttgart-things/harvester/issues/364)

# [3.8.0](https://github.com/stuttgart-things/blueprints/compare/v3.7.0...v3.8.0) (2026-10-04)


### Features

* **flux:** render-cluster-apps -- per-bundle timeout (spec.bundles.<b>.timeout) ([#213](https://github.com/stuttgart-things/blueprints/issues/213)) ([f8cb669](https://github.com/stuttgart-things/blueprints/commit/f8cb669a8253aa9721067f4ec1de6a7c72e28421)), closes [stuttgart-things/harvester#364](https://github.com/stuttgart-things/harvester/issues/364)

# [3.7.0](https://github.com/stuttgart-things/blueprints/compare/v3.6.2...v3.7.0) (2026-10-04)


### Features

* **flux:** render-cluster-apps -- catalog from an OCIRepository, bundles in layers ([#212](https://github.com/stuttgart-things/blueprints/issues/212)) ([3a9d310](https://github.com/stuttgart-things/blueprints/commit/3a9d310e29c2f7fd66cc10aa5876f593e59fd139)), closes [harvester#364](https://github.com/harvester/issues/364)

## [3.6.2](https://github.com/stuttgart-things/blueprints/compare/v3.6.1...v3.6.2) (2026-10-03)


### Bug Fixes

* **flux:** kcl-flux-instance 0.3.4 and claim-flux-kustomizations 0.4.0 as defaults ([#211](https://github.com/stuttgart-things/blueprints/issues/211)) ([e222f10](https://github.com/stuttgart-things/blueprints/commit/e222f10264f4e0223c56d89eb361c9ba8befa77d)), closes [stuttgart-things/kcl#324](https://github.com/stuttgart-things/kcl/issues/324) [kcl#322](https://github.com/kcl/issues/322)

## [3.6.1](https://github.com/stuttgart-things/blueprints/compare/v3.6.0...v3.6.1) (2026-10-03)


### Bug Fixes

* **flux:** flux-operator 0.61.0, Flux 2.9.6 and flux-cli v2.9.6 as defaults ([#209](https://github.com/stuttgart-things/blueprints/issues/209)) ([cea4dd9](https://github.com/stuttgart-things/blueprints/commit/cea4dd966e6cad6a6ce1cefbfda0426978dfb3eb)), closes [helm#167](https://github.com/helm/issues/167)

# [3.6.0](https://github.com/stuttgart-things/blueprints/compare/v3.5.0...v3.6.0) (2026-09-29)


### Features

* **flux:** render-cluster-apps reads AppProfiles from the catalog and renders bundles with KCL ([#208](https://github.com/stuttgart-things/blueprints/issues/208)) ([3e11cdc](https://github.com/stuttgart-things/blueprints/commit/3e11cdc47dec687f8b9bdb9b3198fff7894904a2)), closes [#206](https://github.com/stuttgart-things/blueprints/issues/206)

# [3.5.0](https://github.com/stuttgart-things/blueprints/compare/v3.4.0...v3.5.0) (2026-09-29)


### Features

* **flux:** render-cluster-apps renders catalog apps and their secrets from one profile ([#207](https://github.com/stuttgart-things/blueprints/issues/207)) ([b334cd4](https://github.com/stuttgart-things/blueprints/commit/b334cd48da0f8d9d269943863889c87f5267970c)), closes [#206](https://github.com/stuttgart-things/blueprints/issues/206)

# [3.4.0](https://github.com/stuttgart-things/blueprints/compare/v3.3.0...v3.4.0) (2026-09-29)


### Features

* **secrets:** generate per-cluster SOPS secrets from a profile ([#204](https://github.com/stuttgart-things/blueprints/issues/204)) ([d756415](https://github.com/stuttgart-things/blueprints/commit/d756415f0f0e054083b91edc6d41fedccda42296))

# [3.3.0](https://github.com/stuttgart-things/blueprints/compare/v3.2.2...v3.3.0) (2026-09-22)


### Features

* **vm:** ansibleEnv in the profile, checked before Terraform runs ([#203](https://github.com/stuttgart-things/blueprints/issues/203)) ([1e30974](https://github.com/stuttgart-things/blueprints/commit/1e3097491e2e376277d2670146777fc885e517d2)), closes [stuttgart-things/stuttgart-things#3114](https://github.com/stuttgart-things/stuttgart-things/issues/3114)

## [3.2.2](https://github.com/stuttgart-things/blueprints/compare/v3.2.1...v3.2.2) (2026-09-08)


### Bug Fixes

* pin KCL module refs with ?tag= instead of an inline :version ([#200](https://github.com/stuttgart-things/blueprints/issues/200)) ([df7758a](https://github.com/stuttgart-things/blueprints/commit/df7758a6960851296e0010d536d7fd3f23e5e742)), closes [stuttgart-things/kcl#231](https://github.com/stuttgart-things/kcl/issues/231)

## [3.2.1](https://github.com/stuttgart-things/blueprints/compare/v3.2.0...v3.2.1) (2026-09-02)


### Bug Fixes

* **vm:** default to harvester-vm 0.3.0 for a settable storage class ([#198](https://github.com/stuttgart-things/blueprints/issues/198)) ([748556f](https://github.com/stuttgart-things/blueprints/commit/748556fe60b064581f430355d23738b7ca923501)), closes [stuttgart-things/kcl#228](https://github.com/stuttgart-things/kcl/issues/228) [#197](https://github.com/stuttgart-things/blueprints/issues/197)

# [3.2.0](https://github.com/stuttgart-things/blueprints/compare/v3.1.1...v3.2.0) (2026-09-01)


### Features

* **vm:** add BakeHarvester for control-plane-free VM bootstrap ([#193](https://github.com/stuttgart-things/blueprints/issues/193)) ([a2c2d1c](https://github.com/stuttgart-things/blueprints/commit/a2c2d1ce627f4ae8873d8da447a456095f4661a7))

## [3.1.1](https://github.com/stuttgart-things/blueprints/compare/v3.1.0...v3.1.1) (2026-09-01)


### Bug Fixes

* lint every changed module, and propagate three discarded errors ([#195](https://github.com/stuttgart-things/blueprints/issues/195)) ([94cef79](https://github.com/stuttgart-things/blueprints/commit/94cef795a1f8eb70832da9a317595cd85595d18d))

# [3.1.0](https://github.com/stuttgart-things/blueprints/compare/v3.0.1...v3.1.0) (2026-09-01)


### Features

* unify the dagger engine version at v0.21.8 and test changed modules on every PR ([#194](https://github.com/stuttgart-things/blueprints/issues/194)) ([4be9355](https://github.com/stuttgart-things/blueprints/commit/4be9355ca5456087507840767ed631b027c60dd9))

## [3.0.1](https://github.com/stuttgart-things/blueprints/compare/v3.0.0...v3.0.1) (2026-08-28)


### Bug Fixes

* **argocd:** let a vault env file pin its host to an address ([#192](https://github.com/stuttgart-things/blueprints/issues/192)) ([a468058](https://github.com/stuttgart-things/blueprints/commit/a468058e2d2e869364347c81b7328d601c76696b)), closes [#dagger-runner-2](https://github.com/stuttgart-things/blueprints/issues/dagger-runner-2)

# [3.0.0](https://github.com/stuttgart-things/blueprints/compare/v2.9.3...v3.0.0) (2026-08-25)


### Features

* release the ClusterIssuer split out of CreateVaultKubernetesAuth ([2129fed](https://github.com/stuttgart-things/blueprints/commit/2129fed156c20099a72325efbba5f25b869b082b))


### BREAKING CHANGES

* --issuer-name, --issuer-pki-path and --issuer-namespace are
removed from create-vault-kubernetes-auth. --ca-secret-name now gates the
cert-manager phase on its own and defaults to empty; --ca-secret-namespace
replaces --issuer-namespace for the Secret's location. The ClusterIssuer and its
TokenRequest RBAC move to the flux bundle component
infra/cert-manager/components/vault-issuer, because applying them from the
pipeline required cert-manager's CRDs to already exist and cert-manager arrives
with Flux, after this step runs.

## [2.9.3](https://github.com/stuttgart-things/blueprints/compare/v2.9.2...v2.9.3) (2026-08-25)


### Bug Fixes

* the auth-mount "already exists" branch could never run ([#190](https://github.com/stuttgart-things/blueprints/issues/190)) ([9eca46a](https://github.com/stuttgart-things/blueprints/commit/9eca46acbbdad844e3efe1686502198dd42e6f3e))

## [2.9.2](https://github.com/stuttgart-things/blueprints/compare/v2.9.1...v2.9.2) (2026-08-24)


### Bug Fixes

* **flux:** tell "cannot reach cluster" apart from "not ready yet" ([116104b](https://github.com/stuttgart-things/blueprints/commit/116104bea960d0364e062008c8837d4dbbc9ce09)), closes [kcl#221](https://github.com/kcl/issues/221)

## [2.9.1](https://github.com/stuttgart-things/blueprints/compare/v2.9.0...v2.9.1) (2026-08-24)


### Bug Fixes

* **flux:** render-infra dropped all but the first substitute variable ([aa9bc83](https://github.com/stuttgart-things/blueprints/commit/aa9bc83709c6e351e8b28304b7739558914342eb))

# [2.9.0](https://github.com/stuttgart-things/blueprints/compare/v2.8.1...v2.9.0) (2026-08-24)


### Features

* **flux:** bootstrap-infra rendert Infra-Kustomizations aus values.yaml ([e4c2582](https://github.com/stuttgart-things/blueprints/commit/e4c258261588f5cec20a0f4ae4b3f854dab1bda0)), closes [#182](https://github.com/stuttgart-things/blueprints/issues/182) [dagger#334](https://github.com/dagger/issues/334) [218/#220](https://github.com/stuttgart-things/blueprints/issues/220)

## [2.8.1](https://github.com/stuttgart-things/blueprints/compare/v2.8.0...v2.8.1) (2026-08-24)


### Bug Fixes

* **argocd:** stop CreateVaultKubernetesAuth creating an unused namespace ([7aee73b](https://github.com/stuttgart-things/blueprints/commit/7aee73b450d6b8b46efb85021cd7581c8f546c72))

# [2.8.0](https://github.com/stuttgart-things/blueprints/compare/v2.7.1...v2.8.0) (2026-08-24)


### Features

* **argocd:** let CreateVaultKubernetesAuth create the cert-manager issuer ([5af658d](https://github.com/stuttgart-things/blueprints/commit/5af658d20b66bf920e17f4b8e3f032498f76dac2))

## [2.7.1](https://github.com/stuttgart-things/blueprints/compare/v2.7.0...v2.7.1) (2026-08-24)


### Bug Fixes

* **configuration:** let CreateAnsibleRequirementFiles bust its render cache ([479e9b2](https://github.com/stuttgart-things/blueprints/commit/479e9b2429e6ef724dc56a6daa7ac96373d24c57))

# [2.7.0](https://github.com/stuttgart-things/blueprints/compare/v2.6.1...v2.7.0) (2026-08-24)


### Features

* **argocd:** let CreateVaultKubernetesAuth split reviewer from workload SA ([1d9c3a2](https://github.com/stuttgart-things/blueprints/commit/1d9c3a2fcaf4ec7c2d9b4214b1f8d90cce1d287f))

## [2.6.1](https://github.com/stuttgart-things/blueprints/compare/v2.6.0...v2.6.1) (2026-08-23)


### Bug Fixes

* **vm:** decrypted secrets no longer land in the build log ([#181](https://github.com/stuttgart-things/blueprints/issues/181)) ([7a29842](https://github.com/stuttgart-things/blueprints/commit/7a29842c35e03c008087c3bb10ac49e1403eded2)), closes [hi#entropy](https://github.com/hi/issues/entropy)

# [2.6.0](https://github.com/stuttgart-things/blueprints/compare/v2.5.1...v2.6.0) (2026-08-21)


### Features

* **vm:** plumb env secrets through to the ansible module ([#180](https://github.com/stuttgart-things/blueprints/issues/180)) ([6797cb4](https://github.com/stuttgart-things/blueprints/commit/6797cb49ec9acb92a66e7de1b20b639872eaa167))

## [2.5.1](https://github.com/stuttgart-things/blueprints/compare/v2.5.0...v2.5.1) (2026-08-21)


### Bug Fixes

* **vm:** sync collection pins to canonical list, drop dead release asset globs ([ce326ca](https://github.com/stuttgart-things/blueprints/commit/ce326ca94fa6b77df3ac93c796d071252c261069)), closes [#179](https://github.com/stuttgart-things/blueprints/issues/179)

# [2.5.0](https://github.com/stuttgart-things/blueprints/compare/v2.4.1...v2.5.0) (2026-08-21)


### Features

* **vm:** bump dagger deps to v0.123.0 (ansible 14.3.1, terraform 1.15.9) ([e1c35d8](https://github.com/stuttgart-things/blueprints/commit/e1c35d8efd0941e8b978df6581d27a75c0474c74)), closes [#176](https://github.com/stuttgart-things/blueprints/issues/176)

## [2.4.1](https://github.com/stuttgart-things/blueprints/compare/v2.4.0...v2.4.1) (2026-05-27)


### Bug Fixes

* **argocd:** rename CreateVaultK8sAuth → CreateVaultKubernetesAuth ([233f2df](https://github.com/stuttgart-things/blueprints/commit/233f2dfc6a0532ac7edaab7daec8914eddee9c36)), closes [#2247](https://github.com/stuttgart-things/blueprints/issues/2247)

# [2.4.0](https://github.com/stuttgart-things/blueprints/compare/v2.3.1...v2.4.0) (2026-05-14)


### Features

* feat/add-argocd-vault-eso-bootstrap ([8fb736d](https://github.com/stuttgart-things/blueprints/commit/8fb736d84966c585ba0cafc7f4dabda00a67dc17))

## [2.3.1](https://github.com/stuttgart-things/blueprints/compare/v2.3.0...v2.3.1) (2026-05-13)


### Bug Fixes

* **argocd:** bump default KCL module to clusterbook-cluster-gen:0.3.0 ([7490199](https://github.com/stuttgart-things/blueprints/commit/74901995c40f14c56de5e01596f1c08bd2b2e6fb)), closes [#155](https://github.com/stuttgart-things/blueprints/issues/155) [#155](https://github.com/stuttgart-things/blueprints/issues/155)

# [2.3.0](https://github.com/stuttgart-things/blueprints/compare/v2.2.1...v2.3.0) (2026-05-12)


### Bug Fixes

* fix/update-argocd-vault ([c242aa5](https://github.com/stuttgart-things/blueprints/commit/c242aa5fab4ba10fded2e17ce3e9b8be6ea0ba53))


### Features

* **argocd:** cacheBuster arg on bootstrap + create-vault-issuer ([#169](https://github.com/stuttgart-things/blueprints/issues/169)) ([cfc6345](https://github.com/stuttgart-things/blueprints/commit/cfc6345fba95945fcd0810fbcff672e98a116d38)), closes [#158](https://github.com/stuttgart-things/blueprints/issues/158) [dagger#267](https://github.com/dagger/issues/267) [#2170](https://github.com/stuttgart-things/blueprints/issues/2170) [#168](https://github.com/stuttgart-things/blueprints/issues/168) [stuttgart-things/stuttgart-things#2169](https://github.com/stuttgart-things/stuttgart-things/issues/2169) [#2170](https://github.com/stuttgart-things/blueprints/issues/2170)

## [2.2.1](https://github.com/stuttgart-things/blueprints/compare/v2.2.0...v2.2.1) (2026-05-10)


### Bug Fixes

* **argocd:** vault env file uses camelCase keys + optional vaultCaBundle ([#167](https://github.com/stuttgart-things/blueprints/issues/167)) ([3a7f09c](https://github.com/stuttgart-things/blueprints/commit/3a7f09cd59b33d519e78c83dc472092aa76a150a))

# [2.2.0](https://github.com/stuttgart-things/blueprints/compare/v2.1.4...v2.2.0) (2026-05-10)


### Bug Fixes

* **argocd:** bump dagger pins to v0.112.1 + render vault-issuer manifests via dag.Templating ([#165](https://github.com/stuttgart-things/blueprints/issues/165)) ([840e70f](https://github.com/stuttgart-things/blueprints/commit/840e70f91a4bb7a4bfdc7142e3f6005d4a98844e)), closes [stuttgart-things/dagger#268](https://github.com/stuttgart-things/dagger/issues/268) [#159](https://github.com/stuttgart-things/blueprints/issues/159)
* fix/argocd-vault-k8s ([21f7ec9](https://github.com/stuttgart-things/blueprints/commit/21f7ec94d6a101dd6e691017f705f9b339baa41e))


### Features

* **argocd:** add create-vault-issuer (Vault HTTP only, GitOps for K8s) ([#164](https://github.com/stuttgart-things/blueprints/issues/164)) ([a57c885](https://github.com/stuttgart-things/blueprints/commit/a57c8853f4118bcb8a600ac874725c647471fc7f)), closes [#163](https://github.com/stuttgart-things/blueprints/issues/163) [#163](https://github.com/stuttgart-things/blueprints/issues/163)

## [2.1.4](https://github.com/stuttgart-things/blueprints/compare/v2.1.3...v2.1.4) (2026-05-10)


### Bug Fixes

* **deps:** pick up dagger v0.112.0 cache-bust fix ([bfd9c39](https://github.com/stuttgart-things/blueprints/commit/bfd9c392c8778d6ef66eadd2bf9f1c656bca7567)), closes [#159](https://github.com/stuttgart-things/blueprints/issues/159) [#159](https://github.com/stuttgart-things/blueprints/issues/159) [stuttgart-things/dagger#267](https://github.com/stuttgart-things/dagger/issues/267) [#160](https://github.com/stuttgart-things/blueprints/issues/160) [#158](https://github.com/stuttgart-things/blueprints/issues/158)

## [2.1.1](https://github.com/stuttgart-things/blueprints/compare/v2.1.0...v2.1.1) (2026-05-09)


### Bug Fixes

* **argocd:** preserve PR branch state on render failure (closes [#156](https://github.com/stuttgart-things/blueprints/issues/156)) ([95e20e1](https://github.com/stuttgart-things/blueprints/commit/95e20e103b130b9a643068dfbccc75c296fe6d47)), closes [stuttgart-things/stuttgart-things#2136](https://github.com/stuttgart-things/stuttgart-things/issues/2136)
* fix/update-argocd-git ([2db8503](https://github.com/stuttgart-things/blueprints/commit/2db8503ef4ea1334e01e4d00d77f09b5e87b3e5e))

# [2.1.0](https://github.com/stuttgart-things/blueprints/compare/v2.0.0...v2.1.0) (2026-05-01)


### Features

* feat/add-cluster-network-detection ([562ce2e](https://github.com/stuttgart-things/blueprints/commit/562ce2e527695a40d8ad5b2b593cb9f56758b450))

# [2.0.0](https://github.com/stuttgart-things/blueprints/compare/v1.85.0...v2.0.0) (2026-04-29)


### Code Refactoring

* consolidate Terraform execution into vm module ([#143](https://github.com/stuttgart-things/blueprints/issues/143)) ([#150](https://github.com/stuttgart-things/blueprints/issues/150)) ([4cebc27](https://github.com/stuttgart-things/blueprints/commit/4cebc271d9ee4173aa94e04897902559354f4cc2))
* extract helm module from kubernetes-deployment ([#143](https://github.com/stuttgart-things/blueprints/issues/143)) ([#152](https://github.com/stuttgart-things/blueprints/issues/152)) ([5adc083](https://github.com/stuttgart-things/blueprints/commit/5adc083efb11f8068c11bf107b9df1c7960a4c30)), closes [#3](https://github.com/stuttgart-things/blueprints/issues/3)


### Features

* feat/add-argocd-cluster ([6a8ac3a](https://github.com/stuttgart-things/blueprints/commit/6a8ac3a42e481658191ca110d9d641e1d751520f))


### BREAKING CHANGES

* for callers
===========================

  dagger call -m kubernetes-deployment deploy-helmfile      → dagger call -m helm deploy-helmfile
  dagger call -m kubernetes-deployment deploy-microservices → dagger call -m helm deploy-microservices

All flags carry over unchanged. The remaining kubernetes-deployment
functions (deploy-kcl, apply-manifests, install-custom-resource-definitions)
stay where they are.

Docs
====
- New helm/README.md with apply / destroy / template + multi-helmfile
  examples and a migration table
- kubernetes-deployment/README.md gains a "thin orchestrator" intro and
  a "moved to helm" pointer
* for callers:
  dagger call -m configuration terraform-apply  ->  dagger call -m vm execute-terraform
  dagger call -m configuration terraform-output ->  dagger call -m vm output-terraform-run
All flags carry over unchanged.

Co-authored-by: sthings user <sthings@dev-vm3.tiab.labda.sva.de>
Co-authored-by: Claude Opus 4.7 (1M context) <noreply@anthropic.com>

# [1.85.0](https://github.com/stuttgart-things/blueprints/compare/v1.84.0...v1.85.0) (2026-04-27)


### Features

* feat/add-flux ([92db46a](https://github.com/stuttgart-things/blueprints/commit/92db46abc979dae32333f29f3a97fb426ad8accd))

# [1.84.0](https://github.com/stuttgart-things/blueprints/compare/v1.83.0...v1.84.0) (2026-04-27)


### Features

* feat/update-git-deps ([0b6ca06](https://github.com/stuttgart-things/blueprints/commit/0b6ca06c5c9c8116112e2503ca12862589407c92))

# [1.83.0](https://github.com/stuttgart-things/blueprints/compare/v1.82.0...v1.83.0) (2026-04-26)


### Features

* feat/add-vm-outputs-return ([dc4ffb1](https://github.com/stuttgart-things/blueprints/commit/dc4ffb1c92b54b2942c5ff11267996be48142b86))

# [1.82.0](https://github.com/stuttgart-things/blueprints/compare/v1.81.0...v1.82.0) (2026-04-22)


### Features

* feat/add-create-secrets-file ([4c7aad2](https://github.com/stuttgart-things/blueprints/commit/4c7aad2c4df05c155dc2e7b9d22257b17c188751))

# [1.81.0](https://github.com/stuttgart-things/blueprints/compare/v1.80.0...v1.81.0) (2026-04-21)


### Features

* feat/update-flux-boostrap ([b5b6d12](https://github.com/stuttgart-things/blueprints/commit/b5b6d122375aad2a547af3cc90976e3722239e6d))

# [1.80.0](https://github.com/stuttgart-things/blueprints/compare/v1.79.0...v1.80.0) (2026-04-15)


### Features

* feat/add-sops-generation ([8d9429b](https://github.com/stuttgart-things/blueprints/commit/8d9429ba5c68cd5d5732037609458a299aaf6175))

# [1.79.0](https://github.com/stuttgart-things/blueprints/compare/v1.78.1...v1.79.0) (2026-04-06)


### Features

* feat/add-tf-config ([274834c](https://github.com/stuttgart-things/blueprints/commit/274834cb93305e8513ce6158dc55f09d413f1850))

## [1.78.1](https://github.com/stuttgart-things/blueprints/compare/v1.78.0...v1.78.1) (2026-03-31)


### Bug Fixes

* fix/update-dagger-moudle-deps ([f289330](https://github.com/stuttgart-things/blueprints/commit/f289330571bc6ff126383ddfaa91e95a9ca7724f))

# [1.78.0](https://github.com/stuttgart-things/blueprints/compare/v1.77.0...v1.78.0) (2026-03-31)


### Features

* feat/update-dagger-go-mod ([382b583](https://github.com/stuttgart-things/blueprints/commit/382b583854923a5e640fbe457096d1ca289f15ea))

# [1.77.0](https://github.com/stuttgart-things/blueprints/compare/v1.76.0...v1.77.0) (2026-03-31)


### Features

* feat/update-docker ([c925e83](https://github.com/stuttgart-things/blueprints/commit/c925e830cee0fac8ff0a7c0ab6868d1adc36835b))

# [1.76.0](https://github.com/stuttgart-things/blueprints/compare/v1.75.0...v1.76.0) (2026-03-30)


### Features

* feat/add-sops-vm-bake ([b6036f1](https://github.com/stuttgart-things/blueprints/commit/b6036f1bf72f4e34ca795b6000e76bedfd2b768a))

# [1.75.0](https://github.com/stuttgart-things/blueprints/compare/v1.74.0...v1.75.0) (2026-03-28)


### Features

* **vmtemplate:** bump git module to v0.87.1 (idempotent CreateGithubBranch) ([18fc4c7](https://github.com/stuttgart-things/blueprints/commit/18fc4c7dd71c6d72ffad690f1fc6f4f975de0859))

# [1.74.0](https://github.com/stuttgart-things/blueprints/compare/v1.73.0...v1.74.0) (2026-03-28)


### Features

* fix/render-bm-template ([99ccb15](https://github.com/stuttgart-things/blueprints/commit/99ccb15b36ed590e87266e6bd22ec75fbfb162da))

# [1.73.0](https://github.com/stuttgart-things/blueprints/compare/v1.72.0...v1.73.0) (2026-03-27)


### Features

* feat/update-template-git ([d893041](https://github.com/stuttgart-things/blueprints/commit/d893041dfe0e9cb3af4f09c7a9c105c85cc0d529))

# [1.72.0](https://github.com/stuttgart-things/blueprints/compare/v1.71.0...v1.72.0) (2026-03-27)


### Features

* feat/add-vmtemplate-rendering ([ca13375](https://github.com/stuttgart-things/blueprints/commit/ca133751716ffd15a65d1e8e8de01759bc399220))

# [1.71.0](https://github.com/stuttgart-things/blueprints/compare/v1.70.0...v1.71.0) (2026-03-18)


### Features

* feat/update-flux-cli ([7a3156f](https://github.com/stuttgart-things/blueprints/commit/7a3156f6f88e7aad55c0fa3510c63841e24f7666))

# [1.70.0](https://github.com/stuttgart-things/blueprints/compare/v1.69.0...v1.70.0) (2026-03-14)


### Features

* add flux-destroy usage example to README ([e891702](https://github.com/stuttgart-things/blueprints/commit/e8917027ac0334f76393406e8e19d5f6d215ea49))
* add FluxDestroy function for clean Flux teardown ([0d04338](https://github.com/stuttgart-things/blueprints/commit/0d04338dc7a00003db3c965bd5e486a98f5d8549))
* feat/add-flux-destroy ([b790a35](https://github.com/stuttgart-things/blueprints/commit/b790a3558e3b62d66ff694687b5eaa0ff2dba838))

# [1.69.0](https://github.com/stuttgart-things/blueprints/compare/v1.68.0...v1.69.0) (2026-03-08)


### Features

* feat/add-mulitple-ansible-commits-change-filenames ([4c8f03a](https://github.com/stuttgart-things/blueprints/commit/4c8f03a5b399a56e4f02fc327913e46eca06a9f2))

# [1.68.0](https://github.com/stuttgart-things/blueprints/compare/v1.67.0...v1.68.0) (2026-03-08)


### Features

* feat/119-deploy-kcl ([ecd1907](https://github.com/stuttgart-things/blueprints/commit/ecd19070a8713111bdf1d4e164c32f2900ef137e))

# [1.67.0](https://github.com/stuttgart-things/blueprints/compare/v1.66.0...v1.67.0) (2026-03-04)


### Features

* feat/udpate-ansible ([2ced31f](https://github.com/stuttgart-things/blueprints/commit/2ced31f94d06750f53fb2c3fdd34001be9b848ce))

# [1.66.0](https://github.com/stuttgart-things/blueprints/compare/v1.65.0...v1.66.0) (2026-03-03)


### Features

* feat/update-flux-boostrap ([d05bfa5](https://github.com/stuttgart-things/blueprints/commit/d05bfa50b3a8010742902672d342aa4f9cfdf249))

# [1.65.0](https://github.com/stuttgart-things/blueprints/compare/v1.64.0...v1.65.0) (2026-03-02)


### Features

* feat/update-vm-ansible ([03258e6](https://github.com/stuttgart-things/blueprints/commit/03258e67a60c39fd0548893cdc894ff56dbac818))

# [1.64.0](https://github.com/stuttgart-things/blueprints/compare/v1.63.1...v1.64.0) (2026-03-02)


### Features

* feat/update-bake-sops ([30f5259](https://github.com/stuttgart-things/blueprints/commit/30f525987d763ec3e7e932e77245c031df345ed2))

## [1.63.1](https://github.com/stuttgart-things/blueprints/compare/v1.63.0...v1.63.1) (2026-02-19)


### Bug Fixes

* fix/update-hugo-156 ([fa637ad](https://github.com/stuttgart-things/blueprints/commit/fa637ad1762806de5631a695131b6c047cf6b9b8))

# [1.63.0](https://github.com/stuttgart-things/blueprints/compare/v1.62.0...v1.63.0) (2026-02-18)


### Bug Fixes

* fix/secrets-empty ([4b549ad](https://github.com/stuttgart-things/blueprints/commit/4b549adb5bf668933789947187b5c9668b1be7d5))
* handle empty secrets results in failOn check ([#110](https://github.com/stuttgart-things/blueprints/issues/110)) ([f2135a5](https://github.com/stuttgart-things/blueprints/commit/f2135a5a95725d9cf9e6c29becbcdb294aa235d4))


### Features

* fix/fix-detect-secrets ([b482161](https://github.com/stuttgart-things/blueprints/commit/b4821619b7663fd830a0a117a19cf932199222d5))

# [1.62.0](https://github.com/stuttgart-things/blueprints/compare/v1.61.0...v1.62.0) (2026-02-18)


### Features

* fix/fix-lint-fail-output ([1d17ebc](https://github.com/stuttgart-things/blueprints/commit/1d17ebc85ee666155d4a52ba414f9e0c4d84dfb8))

# [1.61.0](https://github.com/stuttgart-things/blueprints/compare/v1.60.0...v1.61.0) (2026-02-18)


### Features

* feat/add-validate-lint-values ([6a3052e](https://github.com/stuttgart-things/blueprints/commit/6a3052e36c073177eadbcab52d41dac89d7ce2cd))

# [1.60.0](https://github.com/stuttgart-things/blueprints/compare/v1.59.0...v1.60.0) (2026-02-18)


### Features

* extract KCL params into dedicated FluxBootstrap flags ([fe807b2](https://github.com/stuttgart-things/blueprints/commit/fe807b28ce0e5ac8e1623b1df3403fa5f3b208bc))
* feat/update-repo-linting ([f70e3b5](https://github.com/stuttgart-things/blueprints/commit/f70e3b582ce95b838ea4abd94d96e1c9a1aa9cd0))

# [1.59.0](https://github.com/stuttgart-things/blueprints/compare/v1.58.0...v1.59.0) (2026-02-17)


### Features

* fix/flux-boostrap ([b37e2cb](https://github.com/stuttgart-things/blueprints/commit/b37e2cb9640efbcdf93bd4223a74abc032151682))

# [1.58.0](https://github.com/stuttgart-things/blueprints/compare/v1.57.0...v1.58.0) (2026-02-16)


### Features

* add FluxBootstrap function to kubernetes-deployment module ([79ece42](https://github.com/stuttgart-things/blueprints/commit/79ece421bb6470463572c8a4ce5b7f1c3d1a5b9b))
* feat/add-flux-boostrap ([2438c79](https://github.com/stuttgart-things/blueprints/commit/2438c79be42796c807518da56e4982c308dec048))

# [1.57.0](https://github.com/stuttgart-things/blueprints/compare/v1.56.0...v1.57.0) (2026-02-14)


### Features

* feat/update-crossplane-init ([35a9429](https://github.com/stuttgart-things/blueprints/commit/35a94292a0fae0e0f4cf350c1fc2d7de22a93247))

# [1.56.0](https://github.com/stuttgart-things/blueprints/compare/v1.55.0...v1.56.0) (2026-02-10)


### Bug Fixes

* remove duplicate platform-engineering system declaration ([2f8f3d1](https://github.com/stuttgart-things/blueprints/commit/2f8f3d15ef8e02869c3b52353af473fb8de7a9b6))


### Features

* feat/add-ansible-yaml-params ([4f768d1](https://github.com/stuttgart-things/blueprints/commit/4f768d14e52a550396b26d4390c7966ccfac7443))

# [1.55.0](https://github.com/stuttgart-things/blueprints/compare/v1.54.0...v1.55.0) (2026-02-09)


### Features

* fix/fix-tf-remote-state-bug ([aebda45](https://github.com/stuttgart-things/blueprints/commit/aebda45da94ce4004cd10ad0fdaec6c92d147276))

# [1.54.0](https://github.com/stuttgart-things/blueprints/compare/v1.53.0...v1.54.0) (2026-02-08)


### Features

* fix/add-readme-s3 ([290b223](https://github.com/stuttgart-things/blueprints/commit/290b223075f9902db91b507c250201470f0477c5))

# [1.53.0](https://github.com/stuttgart-things/blueprints/compare/v1.52.1...v1.53.0) (2026-02-08)


### Features

* cu-enabled-scorpion ([b28f0ab](https://github.com/stuttgart-things/blueprints/commit/b28f0aba69c32cfdfe5684143f07bd878166fbb8))

## [1.52.1](https://github.com/stuttgart-things/blueprints/compare/v1.52.0...v1.52.1) (2026-02-07)


### Bug Fixes

* fix/update-vm-tf-inv ([3d4006c](https://github.com/stuttgart-things/blueprints/commit/3d4006cd7bf646a4ac4d2f07d4ced8beae0c9471))

# [1.52.0](https://github.com/stuttgart-things/blueprints/compare/v1.51.0...v1.52.0) (2026-01-30)


### Features

* feat/add-mkdocs ([b094772](https://github.com/stuttgart-things/blueprints/commit/b0947724f87ebaeb09b758360f26ee130eb54ff3))
* feat/add-sops-crossplane-config ([c1eae54](https://github.com/stuttgart-things/blueprints/commit/c1eae546a202d82d046c4787c905b56a49662e62))
* main ([8bae3f7](https://github.com/stuttgart-things/blueprints/commit/8bae3f743b6f3d037616754fd9588baf99db3c3d))
* main ([287c26b](https://github.com/stuttgart-things/blueprints/commit/287c26b08dc49c0b273c5f82975f8134b77bf9bc))

# [1.51.0](https://github.com/stuttgart-things/blueprints/compare/v1.50.0...v1.51.0) (2026-01-26)


### Features

* feat/add-scan-to-image-bakery ([b2edca7](https://github.com/stuttgart-things/blueprints/commit/b2edca703a3b97a2b7df98a1927193277ce615ea))

# [1.50.0](https://github.com/stuttgart-things/blueprints/compare/v1.49.1...v1.50.0) (2026-01-20)


### Features

* fix/rendering-index-presentation-slide ([0836a5c](https://github.com/stuttgart-things/blueprints/commit/0836a5c0483b49b9d0b311b5e82a1cfb0874f2b3))

## [1.49.1](https://github.com/stuttgart-things/blueprints/compare/v1.49.0...v1.49.1) (2026-01-18)


### Bug Fixes

* fix/fix-vars-intro-slide-tpl ([e554dba](https://github.com/stuttgart-things/blueprints/commit/e554dbac8cfec76262b78fcf25a0a68124d097e5))

# [1.49.0](https://github.com/stuttgart-things/blueprints/compare/v1.48.0...v1.49.0) (2026-01-18)


### Features

* fix/variables-merge-presentation ([d6277b4](https://github.com/stuttgart-things/blueprints/commit/d6277b43ed1c464a88648bc0ba296d72a08b674a))

# [1.48.0](https://github.com/stuttgart-things/blueprints/compare/v1.47.0...v1.48.0) (2026-01-15)


### Features

* add-slide-content-render ([37e079b](https://github.com/stuttgart-things/blueprints/commit/37e079badef5fe4f4258c70dd50976f9d6f71860))
* fix/ordering-slides-weight ([cf14fd2](https://github.com/stuttgart-things/blueprints/commit/cf14fd239be7c7b78f47f176e84c66533e9189e8))

# [1.47.0](https://github.com/stuttgart-things/blueprints/compare/v1.46.0...v1.47.0) (2026-01-13)


### Features

* feat/add-slide-weight ([4985280](https://github.com/stuttgart-things/blueprints/commit/4985280a1099e19bc56bbff0a5f91238cfdea6ec))
* feat/add-slide-weight ([d60727a](https://github.com/stuttgart-things/blueprints/commit/d60727abc69f8d114f9dab0612b619380f8f24fb))

# [1.46.0](https://github.com/stuttgart-things/blueprints/compare/v1.45.0...v1.46.0) (2026-01-12)


### Features

* feat/update-go-255 ([ed69395](https://github.com/stuttgart-things/blueprints/commit/ed69395f9c4375e9a65e6aeb49a3ec12d8cd4b55))

# [1.45.0](https://github.com/stuttgart-things/blueprints/compare/v1.44.0...v1.45.0) (2026-01-12)


### Features

* feat/add-server-init-presentation ([3a6d7b3](https://github.com/stuttgart-things/blueprints/commit/3a6d7b3fe7c4b1e67fd7daf11e14fbbac1503b11))

# [1.44.0](https://github.com/stuttgart-things/blueprints/compare/v1.43.0...v1.44.0) (2026-01-11)


### Features

* feat/add-helm-state-values ([61ceef1](https://github.com/stuttgart-things/blueprints/commit/61ceef1b2acacc3dcd380372e21f92bbeef8cb82))

# [1.43.0](https://github.com/stuttgart-things/blueprints/compare/v1.42.0...v1.43.0) (2026-01-11)


### Features

* feat/add-crd-install ([cf2228a](https://github.com/stuttgart-things/blueprints/commit/cf2228ae7b52e794e576d52461b232c74a78aa01))

# [1.42.0](https://github.com/stuttgart-things/blueprints/compare/v1.41.0...v1.42.0) (2026-01-10)


### Features

* fefeat/add-k8s-deployment ([e2f6db9](https://github.com/stuttgart-things/blueprints/commit/e2f6db9d13555bfdf4623adce786f1e32a42ba5a))

# [1.41.0](https://github.com/stuttgart-things/blueprints/compare/v1.40.0...v1.41.0) (2026-01-10)


### Features

* feat/add-hugo-init ([68f9580](https://github.com/stuttgart-things/blueprints/commit/68f9580c6359994da8595be7af512c073e82b679))

# [1.40.0](https://github.com/stuttgart-things/blueprints/compare/v1.39.0...v1.40.0) (2026-01-03)


### Features

* fix/remove-unness-kubeconfig ([28fdbc8](https://github.com/stuttgart-things/blueprints/commit/28fdbc8a266396b3777f7f25e164bb0f571225a7))
* main ([eef0888](https://github.com/stuttgart-things/blueprints/commit/eef0888c0b6b9a9f55c1fb6295fda234b6d7cd5a))

# [1.39.0](https://github.com/stuttgart-things/blueprints/compare/v1.38.0...v1.39.0) (2026-01-03)


### Features

* feat/update-kubeconfig-render ([9e25477](https://github.com/stuttgart-things/blueprints/commit/9e254775888ca613ff044e6e458b55617262d584))

# [1.38.0](https://github.com/stuttgart-things/blueprints/compare/v1.37.0...v1.38.0) (2026-01-03)


### Features

* feat/add-kubeconfig-secret-rendering ([6f909e7](https://github.com/stuttgart-things/blueprints/commit/6f909e7d9653332f35cd09cf289117a6339828eb))

# [1.37.0](https://github.com/stuttgart-things/blueprints/compare/v1.36.0...v1.37.0) (2026-01-03)


### Features

* feat/add-kind-cluster ([62d20be](https://github.com/stuttgart-things/blueprints/commit/62d20be6464b7324253076fa84aab46d64df3ab8))
* feat/add-kind-cluster ([2089158](https://github.com/stuttgart-things/blueprints/commit/2089158caa75b53cf0d250eb27ac8051009795d5))
* feat/add-kind-cluster ([4671eeb](https://github.com/stuttgart-things/blueprints/commit/4671eeb0a8b6d421774d30a66dc1dfee2de37783))

# [1.36.0](https://github.com/stuttgart-things/blueprints/compare/v1.35.0...v1.36.0) (2025-12-30)


### Features

* fix/update-vars-configuration-templates ([a369b52](https://github.com/stuttgart-things/blueprints/commit/a369b520297986329a02690a41a457c381d6ade7))

# [1.35.0](https://github.com/stuttgart-things/blueprints/compare/v1.34.2...v1.35.0) (2025-12-30)


### Features

* feat/add-crossplane-blueprint ([a25ebb3](https://github.com/stuttgart-things/blueprints/commit/a25ebb3c4c331aa698a457e05ee734ceac99dfa3))
* feat/add-crossplane-blueprint ([701ba2a](https://github.com/stuttgart-things/blueprints/commit/701ba2ac888ef82a22e213714f711cdcefbcd473))
* feat/add-crossplane-blueprint ([59127ae](https://github.com/stuttgart-things/blueprints/commit/59127ae1b9f5e3518a8fb36f2d053b32509f4097))
* feat/add-crossplane-blueprint ([44849d9](https://github.com/stuttgart-things/blueprints/commit/44849d937d0507e9f48b45bc98117a55112e24e9))

## [1.34.2](https://github.com/stuttgart-things/blueprints/compare/v1.34.1...v1.34.2) (2025-12-12)


### Bug Fixes

* fix/update-config-creation ([fe075dd](https://github.com/stuttgart-things/blueprints/commit/fe075ddfe5c8db68273d1467fb0c7261eaf33fef))

## [1.34.1](https://github.com/stuttgart-things/blueprints/compare/v1.34.0...v1.34.1) (2025-12-09)


### Bug Fixes

* fix/add-config-vsphere-parameters-executionfile ([0a9c8d1](https://github.com/stuttgart-things/blueprints/commit/0a9c8d140be27eb8b073eb6b7bf8e3071e05a3ff))

# [1.34.0](https://github.com/stuttgart-things/blueprints/compare/v1.33.0...v1.34.0) (2025-12-08)


### Features

* feat/update-ansible-exec-inventory ([7649318](https://github.com/stuttgart-things/blueprints/commit/7649318cc3a5676a105202f1c377afa94354ec23))

# [1.33.0](https://github.com/stuttgart-things/blueprints/compare/v1.32.0...v1.33.0) (2025-12-03)


### Features

* feat/add-ansible-module ([56e4cb2](https://github.com/stuttgart-things/blueprints/commit/56e4cb24190286fceb845a753fc37d3c92e9b98c))

# [1.32.0](https://github.com/stuttgart-things/blueprints/compare/v1.31.0...v1.32.0) (2025-12-03)


### Features

* feat/add-kcl-config ([97122d4](https://github.com/stuttgart-things/blueprints/commit/97122d4c7f56f2951e62f7252b56549eda816dc7))
* feat/add-kcl-config ([c7fe98b](https://github.com/stuttgart-things/blueprints/commit/c7fe98b6f47a4a6e08d83a128f1bf59fd1279fcd))
* feat/add-kcl-config ([3b74215](https://github.com/stuttgart-things/blueprints/commit/3b7421562293bfffb9983de42c137685754ef141))

# [1.31.0](https://github.com/stuttgart-things/blueprints/compare/v1.30.1...v1.31.0) (2025-11-30)


### Features

* feat/add-requirements-execution-vm ([0d43fd6](https://github.com/stuttgart-things/blueprints/commit/0d43fd60cb267361ce592a99fdafed6bf79cae49))

## [1.30.1](https://github.com/stuttgart-things/blueprints/compare/v1.30.0...v1.30.1) (2025-11-29)


### Bug Fixes

* fix/update-vsphere-pr ([eaf4ebb](https://github.com/stuttgart-things/blueprints/commit/eaf4ebb5b0861407dc28d50bb11f901739100bf7))

# [1.30.0](https://github.com/stuttgart-things/blueprints/compare/v1.29.0...v1.30.0) (2025-11-29)


### Features

* feat/add-tf-retries ([d806c2b](https://github.com/stuttgart-things/blueprints/commit/d806c2b13159918529492c961ae9e8636ad11c1a))

# [1.29.0](https://github.com/stuttgart-things/blueprints/compare/v1.28.0...v1.29.0) (2025-11-26)


### Features

* feat/add-executing-file ([b385d17](https://github.com/stuttgart-things/blueprints/commit/b385d170e0dabee919a1b7ebb9ce6f2918a72135))

# [1.28.0](https://github.com/stuttgart-things/blueprints/compare/v1.27.0...v1.28.0) (2025-11-25)


### Features

* feat/add-vm-config-profile ([6844a6a](https://github.com/stuttgart-things/blueprints/commit/6844a6af25aa6c143bda8ad42016e13fcd4ce7c7))

# [1.27.0](https://github.com/stuttgart-things/blueprints/compare/v1.26.0...v1.27.0) (2025-11-25)


### Features

* feat/add-readme-rendering ([7c1281a](https://github.com/stuttgart-things/blueprints/commit/7c1281acca55371f6c6eafafe5746dfd05b28ee6))

# [1.26.0](https://github.com/stuttgart-things/blueprints/compare/v1.25.0...v1.26.0) (2025-11-25)


### Features

* feat/add-config-validation ([8ae2379](https://github.com/stuttgart-things/blueprints/commit/8ae23791dce7a8888f2dd837c3ff279cb613fd2d))

# [1.25.0](https://github.com/stuttgart-things/blueprints/compare/v1.24.0...v1.25.0) (2025-11-24)


### Features

* feat/add-vm-config-generator ([3e1cc50](https://github.com/stuttgart-things/blueprints/commit/3e1cc50a67edd4da117994483aea0849781a18f6))
* feat/add-vm-config-generator ([4595cf4](https://github.com/stuttgart-things/blueprints/commit/4595cf4d6fefaa52e619ba57b8cb9e71145885ca))
* feat/add-vm-config-generator ([9a525e3](https://github.com/stuttgart-things/blueprints/commit/9a525e35937599012569e2fdc1cebeec6056807a))
* feat/add-vm-config-generator ([dd0ec7e](https://github.com/stuttgart-things/blueprints/commit/dd0ec7ec6cd6201cd257703eb79bfb7e004d72b9))
* feat/add-vm-config-generator ([ae43a09](https://github.com/stuttgart-things/blueprints/commit/ae43a091a1bd45e670d3e5c4fee3350497d8ec5e))
* feat/add-vm-config-generator ([dd2790c](https://github.com/stuttgart-things/blueprints/commit/dd2790c0f57a5c4739cb1fc7ca63191c519aa8bc))
* feat/add-vm-config-generator ([5c88c8a](https://github.com/stuttgart-things/blueprints/commit/5c88c8ad81a5b7ff0be76a2d82b4f2e1193998ef))

# [1.24.0](https://github.com/stuttgart-things/blueprints/compare/v1.23.0...v1.24.0) (2025-11-17)


### Features

* feat/add-helmfile-analyze ([f69363d](https://github.com/stuttgart-things/blueprints/commit/f69363d88af42305c80a6c76d83a693445989ffc))

# [1.23.0](https://github.com/stuttgart-things/blueprints/compare/v1.22.0...v1.23.0) (2025-11-17)


### Features

* feat/update-kubernetes-module ([8aa3b1a](https://github.com/stuttgart-things/blueprints/commit/8aa3b1aa45496d93171ee5494b8bd69a4ad0aeb1))

# [1.22.0](https://github.com/stuttgart-things/blueprints/compare/v1.21.0...v1.22.0) (2025-11-16)


### Features

* feat/add-k8s-config ([066fd6b](https://github.com/stuttgart-things/blueprints/commit/066fd6b03bb67f584b56788161134e52d074a880))

# [1.21.0](https://github.com/stuttgart-things/blueprints/compare/v1.20.0...v1.21.0) (2025-11-15)


### Features

* feat/add-ai-gh-issue-creation ([5057d29](https://github.com/stuttgart-things/blueprints/commit/5057d29d98f01c0451e25d65e858223c5439f0a5))

# [1.20.0](https://github.com/stuttgart-things/blueprints/compare/v1.19.0...v1.20.0) (2025-11-12)


### Features

* feat/add-precommit-checks ([63e2626](https://github.com/stuttgart-things/blueprints/commit/63e2626de14f819ebd8ad65b3f5fd6c91ef2ba08))
* feat/add-precommit-checks ([6a560f5](https://github.com/stuttgart-things/blueprints/commit/6a560f5f6c3836ada0e4f5c934d1aa6943309da4))

# [1.19.0](https://github.com/stuttgart-things/blueprints/compare/v1.18.0...v1.19.0) (2025-10-28)


### Features

* feat/update-ai-model-analze.linting ([d4534ff](https://github.com/stuttgart-things/blueprints/commit/d4534fff9e9e5e8619362abbb7b826a1f880826f))

# [1.18.0](https://github.com/stuttgart-things/blueprints/compare/v1.17.0...v1.18.0) (2025-10-28)


### Features

* feat/add-linting-issue-creation ([09455a1](https://github.com/stuttgart-things/blueprints/commit/09455a1edde1155dcc25293df705e3e3c3d535bf))

# [1.17.0](https://github.com/stuttgart-things/blueprints/compare/v1.16.1...v1.17.0) (2025-10-27)


### Features

* feat/add-default-linting-profiles ([017ba19](https://github.com/stuttgart-things/blueprints/commit/017ba19e6d3d8e2ee5d8ce4e94aef15f6b6adbb5))

## [1.16.1](https://github.com/stuttgart-things/blueprints/compare/v1.16.0...v1.16.1) (2025-10-25)


### Bug Fixes

* fix/update-dagger-json ([9d21dd8](https://github.com/stuttgart-things/blueprints/commit/9d21dd8a5d905b07359b2e7aba37b1933a23796c))

# [1.16.0](https://github.com/stuttgart-things/blueprints/compare/v1.15.0...v1.16.0) (2025-10-25)


### Features

* feat/add-linting-analyze-ai-func ([cfdd5f8](https://github.com/stuttgart-things/blueprints/commit/cfdd5f8ca74e88204442c518de617f3a478a2ec1))

# [1.15.0](https://github.com/stuttgart-things/blueprints/compare/v1.14.0...v1.15.0) (2025-10-24)


### Features

* feat/add-linting ([0d79397](https://github.com/stuttgart-things/blueprints/commit/0d793978c08860a9b094de530838b49fd1829ce0))

# [1.14.0](https://github.com/stuttgart-things/blueprints/compare/v1.13.0...v1.14.0) (2025-10-11)


### Features

* feat/update-ansible-module-vm-moduel ([272be7a](https://github.com/stuttgart-things/blueprints/commit/272be7a260969f109d211db0905be074e095cd9a))

# [1.13.0](https://github.com/stuttgart-things/blueprints/compare/v1.12.1...v1.13.0) (2025-10-05)


### Features

* feat/update-cluster-vm-inventory ([02d9960](https://github.com/stuttgart-things/blueprints/commit/02d9960c8d17b34c8f00dd4a7349e18a266afa86))

## [1.12.1](https://github.com/stuttgart-things/blueprints/compare/v1.12.0...v1.12.1) (2025-09-01)


### Bug Fixes

* fix/cluster-inventory-vm-module ([e3e1e0e](https://github.com/stuttgart-things/blueprints/commit/e3e1e0eeac043fea0a123183a49b75fd8250da22))

# [1.12.0](https://github.com/stuttgart-things/blueprints/compare/v1.11.1...v1.12.0) (2025-09-01)


### Features

* feat/add-vm-timeout ([8919f77](https://github.com/stuttgart-things/blueprints/commit/8919f773266fe759712d401b31eaedcce51a4653))
* feat/update-readme-vm ([107fcf7](https://github.com/stuttgart-things/blueprints/commit/107fcf7b6707e34c1dbb77b9e8070751f5cc5ef8))

## [1.11.1](https://github.com/stuttgart-things/blueprints/compare/v1.11.0...v1.11.1) (2025-07-28)


### Bug Fixes

* fix/add-security-import ([3229be0](https://github.com/stuttgart-things/blueprints/commit/3229be007d8590d44589ca0f19262958da5ea31a))

# [1.11.0](https://github.com/stuttgart-things/blueprints/compare/v1.10.1...v1.11.0) (2025-07-28)


### Features

* feat/update-ldflags-package-go-micro ([afdc62d](https://github.com/stuttgart-things/blueprints/commit/afdc62d4345bb903c26128960d9925ef3d9c4127))

## [1.10.1](https://github.com/stuttgart-things/blueprints/compare/v1.10.0...v1.10.1) (2025-07-26)


### Bug Fixes

* fix/fix-linting-output ([0e120af](https://github.com/stuttgart-things/blueprints/commit/0e120af2fe60e68097f238b6de28dee7d047e5ec))

# [1.10.0](https://github.com/stuttgart-things/blueprints/compare/v1.9.0...v1.10.0) (2025-07-14)


### Features

* feat/add-vm-vault-auth ([d267bff](https://github.com/stuttgart-things/blueprints/commit/d267bffc63f16e7e3f1a9be7d438e0a6afba6fcc))
* feat/add-vm-vault-auth ([0aca9dd](https://github.com/stuttgart-things/blueprints/commit/0aca9dd54d617a321400ec46dc8a4c99cff551bd))

# [1.9.0](https://github.com/stuttgart-things/blueprints/compare/v1.8.0...v1.9.0) (2025-07-13)


### Features

* feat/add-bake-workflow ([7a295c3](https://github.com/stuttgart-things/blueprints/commit/7a295c353db923c63f1b720b3d9e8cb727afd6d0))
* feat/add-bake-workflow ([2446b79](https://github.com/stuttgart-things/blueprints/commit/2446b79b852f5ae447672c9dd2f47b966da2a0ab))
* feat/add-bake-workflow ([ba02d5f](https://github.com/stuttgart-things/blueprints/commit/ba02d5f0abffd646fcacdda1e38bbda8c4f47e60))

# [1.8.0](https://github.com/stuttgart-things/blueprints/compare/v1.7.0...v1.8.0) (2025-07-13)


### Features

* feat/add-k8s-microservice ([106d4e3](https://github.com/stuttgart-things/blueprints/commit/106d4e3bb81c1f96414c2a71d0c692dd725a15f4))
* feat/add-k8s-microservice ([3de7f37](https://github.com/stuttgart-things/blueprints/commit/3de7f37067ebe6e3f29d1f2adfb406f08b9b968c))
* feat/add-k8s-microservice ([f1c01ee](https://github.com/stuttgart-things/blueprints/commit/f1c01eee3a8251fb1e9d34b1306e67ceb0dd0f4b))

# [1.7.0](https://github.com/stuttgart-things/blueprints/compare/v1.6.0...v1.7.0) (2025-07-11)


### Features

* feat/add-test-vm-template-task ([89b401c](https://github.com/stuttgart-things/blueprints/commit/89b401c6686fb21b6c495d40a6798f1e8773f6e8))

# [1.6.0](https://github.com/stuttgart-things/blueprints/compare/v1.5.0...v1.6.0) (2025-07-10)


### Features

* feat/add-go-build-stage ([436a77c](https://github.com/stuttgart-things/blueprints/commit/436a77cd10ff29b01f5c4d0e70c4db9705edd8f6))
* feat/add-go-build-stage ([0e580f7](https://github.com/stuttgart-things/blueprints/commit/0e580f79c7c6b3a08ac7d6029beb970f206e04fe))
* feat/add-go-build-stage ([679eb61](https://github.com/stuttgart-things/blueprints/commit/679eb61b7632694249d048287739ff73c3aa66dc))
* feat/add-go-build-stage ([e4e5f59](https://github.com/stuttgart-things/blueprints/commit/e4e5f5910a8699617f5d265f457c9f5c8254a53b))
* main ([5e8efe3](https://github.com/stuttgart-things/blueprints/commit/5e8efe30823973ea32a009b3660994b041db6e2c))
* main ([0db4fda](https://github.com/stuttgart-things/blueprints/commit/0db4fdab3a03dad39419509d78e5b8480b9b900b))

# [1.5.0](https://github.com/stuttgart-things/blueprints/compare/v1.4.0...v1.5.0) (2025-07-07)


### Features

* feat/add-go-module ([1421bbc](https://github.com/stuttgart-things/blueprints/commit/1421bbca970aa5d94fb67d0560e1a624661faa73))
* feat/add-go-module ([0e1d013](https://github.com/stuttgart-things/blueprints/commit/0e1d0137e57039ec75fefd6f675db3f79dbe67b7))

# [1.4.0](https://github.com/stuttgart-things/blueprints/compare/v1.3.0...v1.4.0) (2025-07-06)


### Features

* feat/add-git-vm ([8758e0a](https://github.com/stuttgart-things/blueprints/commit/8758e0a83fd7c2f15b450b325529bef8f861506b))
* feat/add-git-vm ([71b51c5](https://github.com/stuttgart-things/blueprints/commit/71b51c56f588e506257f2651ac8cf96b9eccd967))
* feat/add-git-vm ([c7e8cad](https://github.com/stuttgart-things/blueprints/commit/c7e8cadc9a07c0b63a6a75409c3d031739d43f68))
* feat/add-git-vm ([8655345](https://github.com/stuttgart-things/blueprints/commit/86553456f64ba7e030468d44daec1d17dde7e423))
* feat/add-git-vm ([4c4c200](https://github.com/stuttgart-things/blueprints/commit/4c4c2000087c4eb1ba7961d966ab003c091676ea))
* feat/add-git-vm ([df3509c](https://github.com/stuttgart-things/blueprints/commit/df3509c9d1a786d71b3a7f5d17616a7042c85d6f))
* feat/add-git-vm ([cc5e794](https://github.com/stuttgart-things/blueprints/commit/cc5e79466d0dd3404ae20866fd99cedc10b5f1af))
* feat/add-git-vm ([0df86a8](https://github.com/stuttgart-things/blueprints/commit/0df86a80ea3f47f83f0ecc2133657fce9bc48661))

# [1.3.0](https://github.com/stuttgart-things/blueprints/compare/v1.2.0...v1.3.0) (2025-06-28)


### Features

* feat/add-git-source-vmtemplate ([f0b45d0](https://github.com/stuttgart-things/blueprints/commit/f0b45d02d31e336140e30fa41455ae5733d4d232))

# [1.2.0](https://github.com/stuttgart-things/blueprints/compare/v1.1.1...v1.2.0) (2025-06-27)


### Features

* feat/add-packer-task ([724499d](https://github.com/stuttgart-things/blueprints/commit/724499d8f2b46b43cd625b7afddda6233a119556))

## [1.1.1](https://github.com/stuttgart-things/blueprints/compare/v1.1.0...v1.1.1) (2025-06-20)


### Bug Fixes

* fix/tf-output-fix ([bac83b4](https://github.com/stuttgart-things/blueprints/commit/bac83b4a6bec07cf6e30395632266c01cc4b2f88))

# [1.1.0](https://github.com/stuttgart-things/blueprints/compare/v1.0.0...v1.1.0) (2025-06-20)


### Features

* feat/add-vm-k8s-inventory ([ca8a3e9](https://github.com/stuttgart-things/blueprints/commit/ca8a3e9e02be821bc21c0b8f33ae6fc66ed234bc))

# 1.0.0 (2025-06-19)


### Bug Fixes

* fix/vm-readme ([1330894](https://github.com/stuttgart-things/blueprints/commit/1330894a4ce878ef54c4c12bead5b6c6d0c06b3f))


### Features

* feat/add-vm-module ([e6f11d9](https://github.com/stuttgart-things/blueprints/commit/e6f11d9890cdbad376f16802ddc59874855501d1))
* feat/add-vm-module ([6011862](https://github.com/stuttgart-things/blueprints/commit/6011862e20fb41ce06cf972236f398b8b065c6ad))
* feat/add-vm-module ([cfa3759](https://github.com/stuttgart-things/blueprints/commit/cfa3759ca413d5a9a44e15ab063b175d67e74b61))
* feat/add-vm-module ([43ff058](https://github.com/stuttgart-things/blueprints/commit/43ff058ef9ceae06f8fa3a9820c2d1b208349019))
* feat/add-vm-module ([60a1521](https://github.com/stuttgart-things/blueprints/commit/60a15219cf31274e23af09792d06ef445e5bb810))
* feat/add-vm-module ([4f588d6](https://github.com/stuttgart-things/blueprints/commit/4f588d6c068c9c65ecbe16e7a5078fe85b45e47b))
* feat/add-vm-module ([edae486](https://github.com/stuttgart-things/blueprints/commit/edae4861202156a6dc9b78b5ba9b6cb912c2fa91))
* feat/add-vm-module ([f4eaceb](https://github.com/stuttgart-things/blueprints/commit/f4eacebe8fed5294de53466b29f27053da891390))
* feat/add-vm-module ([8b11218](https://github.com/stuttgart-things/blueprints/commit/8b11218e0c9691886948b8d3320e16dc31bbd7c5))
* feat/add-vm-module ([b7f64e3](https://github.com/stuttgart-things/blueprints/commit/b7f64e368dc4a9467658f0e7e399058b97798d84))
