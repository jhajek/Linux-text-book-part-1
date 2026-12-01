###############################################################################################################
# Packer Virtualbox-iso documentation: https://developer.hashicorp.com/packer/plugins/builders/virtualbox/iso
###############################################################################################################
locals { timestamp = regex_replace(timestamp(), "[- TZ:]", "") }

packer {
  required_plugins {
    virtualbox = {
      version = ">= 1.0.5"
      source  = "github.com/hashicorp/virtualbox"
    }
  }
}

source "virtualbox-iso" "vault-client" {
    boot_command = [
        "e<wait>",
        "<down><down><down>",
        "<end><bs><bs><bs><bs><wait>",
        "autoinstall ds=nocloud-net\\;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/ ---<wait>",
        "<f10><wait>"
      ]
  boot_wait               = "5s"
  disk_size               = 15000
  guest_additions_path    = "VBoxGuestAdditions_{{ .Version }}.iso"
  guest_os_type           = "Ubuntu_64"
  http_directory          = "subiquity/http"
  http_port_max           = 9200
  http_port_min           = 9001
  iso_checksum            = "${var.iso_checksum}"
  iso_urls                = ["${var.iso_url}"]
  shutdown_command        = "echo 'vagrant' | sudo -S shutdown -P now"
  ssh_username            = "${local.SSH_USER}"
  ssh_password            = "${local.SSH_PASSWORD}"
  ssh_wait_timeout        = "1800s"
  ssh_timeout             = "30m"
  # https://developer.hashicorp.com/packer/integrations/hashicorp/virtualbox/latest/components/builder/iso#optional
  nic_type                = "virtio"
  #chipset                 = "ich9"
  gfx_vram_size           = "32"
  gfx_controller          = "vmsvga"
  #hard_drive_interface    = "virtio"
  cpus                    = 2
  memory                  = "${var.memory_amount}"
  # Change to --nat-localhostreachable1 forced by https://github.com/hashicorp/packer/issues/12118
  vboxmanage              = [["modifyvm", "{{.Name}}", "--nat-localhostreachable1", "on"]]
  virtualbox_version_file = ".vbox_version"
  vm_name                 = "vault-client"
  headless                = "${var.headless_build}"
}

build {
  sources = ["source.virtualbox-iso.vault-client"]

  provisioner "shell" {
    execute_command  = "echo 'vagrant' | {{ .Vars }} sudo -E -S sh '{{ .Path }}'"
    script           = "../scripts/wordpress/post_install_wordpress_install_and_configure.sh"
    environment_vars = ["WP_DATABASE_USER=${local.WP_DATABASE_USER}",
                        "WP_DATABASE_PASSWORD=${local.WP_DATABASE_PASSWORD}",
                        "WP_URL=${local.WP_URL}",
                        "WP_DATABASE=${local.WP_DATABASE}"
                        ]
  }
  
  provisioner "shell" {
    execute_command  = "echo 'vagrant' | {{ .Vars }} sudo -E -S sh '{{ .Path }}'"
    script           = "../scripts/wordpress/post_install_firewalld_install_and_configure.sh"
  }


  post-processor "vagrant" {
    keep_input_artifact = false
    output              = "${var.build_artifact_location}{{ .BuildName }}-${local.timestamp}.box"
  }
}
