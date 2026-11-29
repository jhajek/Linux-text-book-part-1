#!/bin/bash 
set -e
set -v

##############################################################################
# What is Vault?
# Secure, store, and tightly control access to tokens, passwords, 
# certificates, encryption keys for protecting secrets, and other sensitive 
# data using a UI, CLI, or HTTP API.
# https://developer.hashicorp.com/vault/install
##############################################################################

# Enable the Vault service
sudo systemctl enable vault

# Configure the default Vault address as part of the .bashrc profile

