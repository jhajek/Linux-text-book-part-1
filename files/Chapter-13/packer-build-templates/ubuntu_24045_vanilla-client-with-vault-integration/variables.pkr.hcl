variable "headless_build" {
  type =  bool
  default = false
}

variable "memory_amount" {
  type =  string
  default = "4096"
}

variable "iso_url" {
  type = string
  default = "https://mirrors.edge.kernel.org/ubuntu-releases/24.04.5/ubuntu-24.04.5-live-server-amd64.iso"
}

variable "iso_checksum" {
  type = string
  default = "file:http://mirrors.edge.kernel.org/ubuntu-releases/24.04.5/SHA256SUMS"
}

variable "build_artifact_location" {
 
 # If building on your local laptop use the ../build path
  type = string
  default = "../build/"
}

# Syntax for retrieving secrets from Vault
# https://developer.hashicorp.com/packer/docs/templates/hcl_templates/functions/contextual/vault
# These values retrieve the secrets from the Vault at build time
# No value are hard coded
locals {
  SSH_PASSWORD = vault("/secret/data/server-ssh","SSH_PASSWORD")
}

locals {
  SSH_USER = vault("/secret/data/server-ssh","SSH_USER")
}

locals {
  WP_DATABASE_USER = vault("/secret/data/wordpress", "WP_DATABASE_USER")
}

locals {
  WP_DATABASE_PASSWORD = vault("/secret/data/wordpress", "WP_DATABASE_PASSWORD")
}

locals {
  WP_URL = vault("/secret/data/wordpress", "WP_URL")
}

locals {
  WP_DATABASE = vault("/secret/data/wordpress", "WP_DATABASE")
}
