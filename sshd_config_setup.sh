#!/bin/bash
# This script is for to edit the sshd_config file.
CONFIG_FILE="/etc/ssh/sshd_config"
NEW_PORT=6666
GROUP_NAME="Chas_Students"
IFS=$'\n'
# Setting to a non-default port
sudo sed -i \
    -e "s/^#Port.*/Port ${NEW_PORT}/" \ 
    "$CONFIG_FILE"

# Accepting login via pubkey
sudo sed -i \
    -e "s/^#PubkeyAuthentication.*/PubkeyAuthentication yes/" \ 
    "$CONFIG_FILE"

# Denying login via password
sudo sed -i \
    -e "s/^#PasswordAuthentication.*/PasswordAuthentication no/" \ 
    "$CONFIG_FILE"

# Allowing users in group to login via SSH
sudo sed -i \
    -e "s/^#AllowGroups.*/AllowGroups ${GROUP_NAME}/" \ 
    "$CONFIG_FILE"

# Restarting ssh service to apply changes
sudo systemctl restart sshd

# Verifying changes
echo "Veriyfying changes in $CONFIG_FILE:"
grep -E "(Port|PubkeyAuthentication|PasswordAuthentication|AllowGroups)" "$CONFIG_FILE"
echo "All done with $CONFIG_FILE"