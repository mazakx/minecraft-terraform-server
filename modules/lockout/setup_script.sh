#!/bin/bash

MINECRAFTSERVERURL=${mc_server_download_url}

# Install Java
sudo yum install -y java-17-amazon-corretto-headless

# Create minecraft user and server directory
adduser minecraft
mkdir -p /opt/minecraft/server
chown -R minecraft:minecraft /opt/minecraft/

# Add ec2-user to minecraft group so they can access/run files
usermod -aG minecraft ec2-user

# Run setup steps as the minecraft user
sudo -u minecraft bash -c "
  cd /opt/minecraft/server

  # Download the Forge installer
  wget $MINECRAFTSERVERURL

  # Run the installer to set up the modded server
  # The following arguments with 6G will need to be ammended should the instance size be upgraded
  # These values are suitable for the T4g.large instance type
  # For larger instance types, consider increasing the values proportionally
  java -Xms6G -Xmx6G -jar forge-1.19-41.1.0-installer.jar --installServer

  # Make run script executable
  chmod +x run.sh

  # Run once to generate eula.txt
  ./run.sh nogui || true

  # Accept the EULA
  sed -i 's/eula=false/eula=true/' eula.txt
"

# Set group permissions so ec2-user can read and run
chown -R minecraft:minecraft /opt/minecraft/server
chmod -R g+rwX /opt/minecraft/server