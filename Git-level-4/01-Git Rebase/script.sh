#!/bin/bash

cd /usr/src/kodekloudrepos/games || exit 1

# Fetch latest changes
git fetch origin

# Switch to feature branch
git checkout feature

# Rebase feature branch onto master
git rebase master

# Push rebased feature branch
git push origin feature --force
