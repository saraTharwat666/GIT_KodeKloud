#!/bin/bash

cd /usr/src/kodekloudrepos/news || exit 1

# Show current status
git status

# Remove untracked files and directories
git clean -fd

# Discard changes in tracked files
git restore .

# Final status check
git status
