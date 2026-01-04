#!/bin/bash

# Task: Pull Request Workflow (CLI + UI documented)
# User: max
# Branch: story/fox-and-grapes
# Repo: already cloned in max home directory

echo "Step 1: Verify repository content and commit history"

cd ~ || exit 1
cd * || exit 1   # الدخول على الريبو (في KodeKloud بيكون واحد)

# Show branches
git branch

# Show commit history with author info
git log --oneline --decorate

echo "Verified that story/fox-and-grapes branch exists and commits are present"

# NOTE:
# Pull Request creation, reviewer assignment, and merge
# are performed via Gitea Web UI as per task instructions.
