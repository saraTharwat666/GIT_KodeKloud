#!/bin/bash

cd /usr/src/kodekloudrepos/news || exit 1

# Show commit history
git log --oneline

# Reset repository to required commit
git reset --hard <commit-hash-of-add-data.txt>

# Verify history
git log --oneline

# Push rewritten history to remote
git push origin master --force
