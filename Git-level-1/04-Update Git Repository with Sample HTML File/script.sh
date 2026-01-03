#!/bin/bash

# Task: Copy file from jump host and push to Git repository
# Repository: ecommerce
# Branch: master

# This task involves two servers:
# 1. Jump Host (source file)
# 2. Storage Server (git repository)

# Step performed on Jump Host:
# scp /tmp/index.html natasha@ststor01:/tmp/index.html

# Steps performed on Storage Server:
cd /usr/src/kodekloudrepos/ecommerce || exit 1
mv /tmp/index.html .

git add index.html
git commit -m "Add sample index.html file"
git push origin master
