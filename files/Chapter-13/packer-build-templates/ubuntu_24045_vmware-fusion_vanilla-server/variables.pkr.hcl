variable "headless_build" {
  type    = bool
  default = false
}

variable "memory_amount" {
  type    = string
  default = "4096"
}

variable "user-ssh-password" {
  type    = string
  default = "vagrant"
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
