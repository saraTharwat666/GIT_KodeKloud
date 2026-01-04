#!/bin/bash


echo "Installing git and setting up config..."
sudo yum install git -y > /dev/null 2>&1
git config --global user.name "natasha"
git config --global user.email "natasha@xfusioncorp.com"


echo "Creating bare repository..."
sudo git init --bare /opt/ecommerce.git


echo "Setting up the update hook..."
sudo cp /tmp/update /opt/ecommerce.git/hooks/
sudo chmod +x /opt/ecommerce.git/hooks/update

sudo chown -R $USER /opt/ecommerce.git


echo "Cloning the repository..."
sudo mkdir -p /usr/src/kodekloudrepos/ecommerce
sudo chown -R $USER /usr/src/kodekloudrepos/ecommerce
git clone /opt/ecommerce.git /usr/src/kodekloudrepos/ecommerce


echo "Working on xfusioncorp_ecommerce branch..."
cd /usr/src/kodekloudrepos/ecommerce
git checkout -b xfusioncorp_ecommerce
cp /tmp/readme.md .
git add readme.md
git commit -m "Add readme file in xfusioncorp_ecommerce branch"
git push origin xfusioncorp_ecommerce


echo "Testing hook by pushing to master (Expect failure)..."
git checkout -b master

git push origin master || echo "Hook works! Direct push to master was blocked."

echo "Task completed successfully!"