# Ubuntu 24.04.5 vanilla server for VMware Fusion

This Packer template builds an ARM64 Vagrant box from the Ubuntu Server 24.04.5 ISO using the VMware `vmware-iso` builder. It reuses the Ubuntu autoinstall files and post-install script from the copied `packer-build-templates` directory. Build it on an Apple silicon Mac with VMware Fusion; Fusion on Apple silicon cannot run AMD64 guests.

Run the build from this folder on a Mac with VMware Fusion installed:

```bash
mkdir -p ../build
packer init .
packer build .
```

Optional runtime variables:

```bash
packer build -var 'headless_build=true' -var 'memory_amount=8192' .
```

The output Vagrant box is written to the path set by `build_artifact_location` in `variables.pkr.hcl`.
