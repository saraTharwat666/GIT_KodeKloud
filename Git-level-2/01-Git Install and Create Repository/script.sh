#!/bin/bash

# Task: Create a normal Git repository
# Repository: /opt/cluster
# Environment: Storage Server, Stratos DC

# Step 1: Install git
sudo yum install -y git

# Step 2: Create repository directory
sudo mkdir -p /opt/cluster
cd /opt/cluster || exit 1

# Step 3: Initialize a normal (non-bare) repository
sudo git init
