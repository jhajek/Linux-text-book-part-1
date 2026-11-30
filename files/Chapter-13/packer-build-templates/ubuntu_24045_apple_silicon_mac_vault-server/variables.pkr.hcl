variable "memory_amount" {
  type =  string
  default = "4096"
}

variable "SSHPW" {
  # Don't hard code a password here...
  sensitive = true
  type = string
  default = "vagrant"
}

variable "build_artifact_location" {
  type = string
  default = "../build/"
}

variable "iso_url" {
  type = string
  default = "https://cdimage.ubuntu.com/releases/24.04.5/release/ubuntu-24.04.5-live-server-arm64.iso"
}

variable "iso_checksum" {
  type = string
  default = "file:https://cdimage.ubuntu.com/ubuntu/releases/24.04.5/release/SHA256SUMS"
}
