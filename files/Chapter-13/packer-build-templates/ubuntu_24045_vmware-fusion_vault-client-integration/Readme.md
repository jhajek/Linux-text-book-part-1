# Ubuntu 24.04.5 Vault client integration for VMware Fusion

This Packer template builds an ARM64 Ubuntu Server Vagrant box for VMware Fusion and provisions the WordPress client integration. It uses the VMware Fusion boot, EFI, NVMe, and vmxnet3 settings from the VMware vanilla-server template.

This template targets ARM64 VMware Fusion on Apple silicon. It reads build settings from Vault; no credentials or application secrets are stored in this folder. Before building, configure `VAULT_ADDR` and `VAULT_TOKEN` in your shell. Packer's Vault function uses those variables to connect, and the token needs read access to these KV v2 paths:

- `secret/data/server-ssh`: `SSH_USER` and `SSH_PASSWORD`. These must match the `vagrant` account created by the included autoinstall file.
- `secret/data/wordpress`: `WP_DATABASE_USER`, `WP_DATABASE_PASSWORD`, `WP_URL`, and `WP_DATABASE`.

See the [Packer Vault function documentation](https://developer.hashicorp.com/packer/docs/templates/hcl_templates/functions/contextual/vault) for Vault connection setup.

Run from this folder on an Apple silicon Mac with VMware Fusion installed:

```bash
mkdir -p ../build
packer init .
packer build .
```

To build without opening the VM console or with more memory:

```bash
packer build -var 'headless_build=true' -var 'memory_amount=8192' .
```

The output Vagrant box is written to the path set by `build_artifact_location` in `variables.pkr.hcl`.
