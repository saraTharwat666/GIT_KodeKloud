#!/bin/bash            #shebang

# Task: Install Git and create a bare repository
# Environment: Storage Server (Stratos DC)

# Step 1: Install git using yum
sudo yum install -y git

# Step 2: Create bare git repository
sudo git init --bare /opt/apps.git
