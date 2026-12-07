# Ubuntu 24.04.5 Vault and vanilla servers for VMware Fusion

This Packer template builds two ARM64 Vagrant boxes from the Ubuntu Server 24.04.5 ISO: a vanilla server and a Vault server. The Vault installation script runs only for the Vault server build. Build it on an Apple silicon Mac with VMware Fusion; Fusion on Apple silicon cannot run AMD64 guests.

Run the builds from this folder on a Mac with VMware Fusion installed:

```bash
mkdir -p ../build
packer init .
packer build .
```

Optional runtime variables:

```bash
packer build -var 'headless_build=true' -var 'memory_amount=8192' .
```

The output Vagrant boxes are written to the path set by `build_artifact_location` in `variables.pkr.hcl`.
