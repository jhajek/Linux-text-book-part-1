###############################################################################################################
# Packer VMware ISO builder documentation:
# https://developer.hashicorp.com/packer/integrations/vmware/vmware/latest/components/builder/iso
###############################################################################################################
locals { timestamp = regex_replace(timestamp(), "[- TZ:]", "") }

packer {
  required_plugins {
    vmware = {
      source  = "github.com/vmware/vmware"
      version = "~> 2"
    }
    vagrant = {
      source  = "github.com/hashicorp/vagrant"
      version = "~> 1"
    }
  }
}

source "vmware-iso" "ubuntu-vault-server" {
  boot_command = [
    "<esc><wait>",
    "c<wait>",
    "linux /casper/vmlinuz quiet autoinstall ds='nocloud-net;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/' ---<enter><wait>",
    "initrd /casper/initrd<enter><wait>",
    "boot<enter><wait>"
  ]
  boot_wait            = "5s"
  disk_size            = 35000
  guest_os_type        = "arm-ubuntu-64"
  firmware             = "efi"
  http_directory       = "subiquity/http"
  http_port_max        = 9200
  http_port_min        = 9001
  network_adapter_type = "vmxnet3"
  disk_adapter_type    = "nvme"
  iso_checksum         = var.iso_checksum
  iso_urls             = [var.iso_url]
  shutdown_command     = "echo 'vagrant' | sudo -S shutdown -P now"
  ssh_username         = "vagrant"
  ssh_password         = var.user-ssh-password
  ssh_timeout          = "25m"
  cpus                 = 2
  memory               = var.memory_amount
  vm_name              = "ubuntu-vault-server-${local.timestamp}"
  headless             = var.headless_build
}

source "vmware-iso" "ubuntu-vanilla-server" {
  boot_command = [
    "<esc><wait>",
    "c<wait>",
    "linux /casper/vmlinuz quiet autoinstall ds='nocloud-net;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/' ---<enter><wait>",
    "initrd /casper/initrd<enter><wait>",
    "boot<enter><wait>"
  ]
  boot_wait            = "5s"
  disk_size            = 35000
  guest_os_type        = "arm-ubuntu-64"
  firmware             = "efi"
  http_directory       = "subiquity/http"
  http_port_max        = 9200
  http_port_min        = 9001
  network_adapter_type = "vmxnet3"
  disk_adapter_type    = "nvme"
  iso_checksum         = var.iso_checksum
  iso_urls             = [var.iso_url]
  shutdown_command     = "echo 'vagrant' | sudo -S shutdown -P now"
  ssh_username         = "vagrant"
  ssh_password         = var.user-ssh-password
  ssh_timeout          = "25m"
  cpus                 = 2
  memory               = var.memory_amount
  vm_name              = "ubuntu-vanilla-server-${local.timestamp}"
  headless             = var.headless_build
}

build {
  sources = [
    "source.vmware-iso.ubuntu-vault-server",
    "source.vmware-iso.ubuntu-vanilla-server"
  ]

  provisioner "shell" {
    execute_command = "echo 'vagrant' | {{ .Vars }} sudo -E -S sh '{{ .Path }}'"
    script          = "../scripts/post_install_ubuntu_2404_vagrant.sh"
  }

  provisioner "shell" {
    execute_command = "echo 'vagrant' | {{ .Vars }} sudo -E -S sh '{{ .Path }}'"
    script          = "../scripts/post_install_ubuntu_2404_install-vault.sh"
    only            = ["vmware-iso.ubuntu-vault-server"]
  }

  post-processor "vagrant" {
    keep_input_artifact = false
    output              = "${var.build_artifact_location}{{ .BuildName }}-${local.timestamp}.box"
  }
}
