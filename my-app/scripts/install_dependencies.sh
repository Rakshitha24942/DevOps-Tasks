#!/bin/bash

# Install nginx if not already installed
sudo apt update
sudo apt install -y nginx

# Copy index.html to the web server root
sudo cp index.html /var/www/html/
