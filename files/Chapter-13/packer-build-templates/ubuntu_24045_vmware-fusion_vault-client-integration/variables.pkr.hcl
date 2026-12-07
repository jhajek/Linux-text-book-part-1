variable "headless_build" {
  type    = bool
  default = false
}

variable "memory_amount" {
  type    = string
  default = "4096"
}

variable "build_artifact_location" {

  # If building on your local laptop use the ../build path
  type    = string
  default = "../build/"
}

variable "iso_url" {
  type    = string
  default = "https://cdimage.ubuntu.com/ubuntu/releases/24.04/release/ubuntu-24.04.5-live-server-arm64.iso"
}

variable "iso_checksum" {
  type    = string
  default = "file:https://cdimage.ubuntu.com/ubuntu/releases/24.04/release/SHA256SUMS"
}

# These values are read from Vault at build time; no application secrets are stored here.
locals {
  SSH_USER         = vault("/secret/data/server-ssh", "SSH_USER")
  WP_DATABASE_USER = vault("/secret/data/wordpress", "WP_DATABASE_USER")
  WP_URL           = vault("/secret/data/wordpress", "WP_URL")
  WP_DATABASE      = vault("/secret/data/wordpress", "WP_DATABASE")
}

local "SSH_PASSWORD" {
  expression = vault("/secret/data/server-ssh", "SSH_PASSWORD")
  sensitive  = true
}

local "WP_DATABASE_PASSWORD" {
  expression = vault("/secret/data/wordpress", "WP_DATABASE_PASSWORD")
  sensitive  = true
}
