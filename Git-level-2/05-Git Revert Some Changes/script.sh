#!/bin/bash

# Task: Revert the latest commit in /usr/src/kodekloudrepos/cluster
# Commit message: revert cluster message

cd /usr/src/kodekloudrepos/cluster || exit 1

# Revert the latest commit (HEAD)
git revert HEAD --no-edit

# Push revert commit to remote master
git push origin master
