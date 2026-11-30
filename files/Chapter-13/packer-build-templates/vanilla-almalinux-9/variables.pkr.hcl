variable "headless_build" {
  type =  bool
  default = false
}

variable "memory_amount" {
  type =  string
  default = "2048"
}

variable "SSHPW" {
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
  default = "http://almalinux.interhost.co.il/9.9/isos/x86_64/AlmaLinux-9.9-x86_64-boot.iso"
}

variable "iso_checksum" {
  type = string
  default = "file:http://almalinux.interhost.co.il/9.9/isos/x86_64/CHECKSUM"
}
