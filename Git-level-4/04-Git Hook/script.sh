#!/bin/bash

cd /usr/src/kodekloudrepos/beta || exit 1

# Merge feature → master
git checkout master
git merge feature

# Create post-update hook
cat << 'EOF' > .git/hooks/post-update
#!/bin/bash
refname="refs/heads/master"
while read oldrev newrev ref
do
    if [ "$ref" = "$refname" ]; then
        DATE=$(date +%F)
        TAG_NAME="release-$DATE"
        git tag -a "$TAG_NAME" -m "Automated release for $DATE"
        git push origin "$TAG_NAME"
    fi
done
EOF

chmod +x .git/hooks/post-update

# Push master branch (hook will auto-create tag)
git push origin master
