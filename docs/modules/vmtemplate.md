# VM Template Module

Packer workflows with Vault/Git integration for building VM templates, plus validation with a test VM.

## Features

- Run Packer builds for VM templates
- vSphere workflow integration
- Vault authentication support
- Rendering of the configuration, optionally committed to GitHub
- Validation with a test VM and promotion to the golden template

## Usage

### vSphere Workflow

Render the templates, build with Packer, and on request test the result with a VM
and promote it to the golden template:

```bash
export VAULT_ROLE_ID=<your-role-id>
export VAULT_SECRET_ID=<your-secret-id>

dagger call -m vmtemplate run-vsphere-workflow \
  --packer-templates-dir packer/templates/ubuntu \
  --packer-templates "vsphere-base-os.pkr.hcl.tmpl,user-data.tmpl,requirements.yaml.tmpl" \
  --build-dir packer/builds/ubuntu25-labul-vsphere-base-os \
  --env-dir packer/environments \
  --variables-files "labul-vsphere-v2.yaml,build-vars.yaml" \
  --packer-config vsphere-base-os.pkr.hcl \
  --vault-addr https://vault.example.com:8200 \
  --vault-role-id env://VAULT_ROLE_ID \
  --vault-secret-id env://VAULT_SECRET_ID \
  --progress plain -vv
```

All parameters are in the [README](../../vmtemplate/README.md#run-vsphere-workflow).

### Run Packer Build

Basic Packer build for testing:

```bash
dagger call -m vmtemplate bake \
  --packer-config-dir tests/vmtemplate/hello \
  --packer-config hello.pkr.hcl \
  --packer-version 1.13.1 \
  --progress plain -vv
```

## Parameters

### bake

| Parameter | Description |
|-----------|-------------|
| `--packer-config-dir` | Directory containing Packer config |
| `--packer-config` | Packer configuration file name |
| `--packer-version` | Packer version to use |

## Vault Integration

The module supports HashiCorp Vault for secure credential management:

- **AppRole Authentication**: Use `--vault-role-id` and `--vault-secret-id`
- **Token Authentication**: Use `--vault-token` directly
- **Vault Address**: Specify with `--vault-addr`

## Test Data

Example test configurations can be found in:

- `tests/vmtemplate/hello/` - Basic Packer test
- `tests/vmtemplate/render/` - Rendering with several variable files
- `tests/vmtemplate/tfvaulttest/` - Terraform with Vault test
