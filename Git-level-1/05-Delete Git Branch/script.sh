#!/bin/bash

# Task: Delete a Git branch from local and remote repository
# Repository: games
# Branch: xfusioncorp_games

# Navigate to repository
cd /usr/src/kodekloudrepos/games || exit 1

# Delete local branch if exists
git branch -D xfusioncorp_games

# Delete remote branch if exists
git push origin --delete xfusioncorp_games
