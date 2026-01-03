#!/bin/bash

# Task: Create a new Git branch without modifying code
# Repository: /usr/src/kodekloudrepos/cluster
# Branch: xfusioncorp_cluster

# Navigate to repository
cd /usr/src/kodekloudrepos/cluster || exit 1

# Ensure we are on master
git checkout master

# Create new branch
git branch xfusioncorp_cluster

# Optional: push new branch to remote
git push origin xfusioncorp_cluster
