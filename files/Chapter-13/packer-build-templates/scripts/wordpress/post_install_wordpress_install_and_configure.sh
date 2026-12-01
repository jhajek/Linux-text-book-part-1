#!/bin/bash

# Install all the wordpress pre-reqs
# When doing sudo apt install, use the -y option to auto accept the 
# installation prompt otherwise your installation will hang forever 
# waiting for a Y key to be pressed
sudo apt install -y nginx mariadb-server php8.5 php8.5-cli php8.5-mysql php8.5-curl php8.5-gd php8.5-mbstring php8.5-xml php8.5-zip

# Add the additional steps needed to complete lab 12: download and extract the 
# WordPress content and move to the correct location for Nginx to server the files


# Enable and Start the required services


# Modify the templated values in the Wordpress wp-config-sample.php 
# Using inline MySQL statements from the textbook section:  Inline SQL commands
# But use the environment variables from the Vault server you configured in the Packer Provisioner phase
# DO NOT HARDCODE SECRETS!
# Watch out for '' vs "" they have different meanings here, we want to have our variables interpreted inside of a string

sudo mysql -e "CREATE DATABASE $WP_DATABASE;"

# Add the three additional statements following the above convention
