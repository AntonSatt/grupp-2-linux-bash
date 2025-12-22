#!/bin/bash
#
# Not really needed this is for 5.1 
# 
#MY_USER=$(whoami)
#echo "$MY_USER ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/nopasswd > /dev/null
#sudo chmod 0440 /etc/sudoers.d/nopasswd
sudo apt update

sudo apt install vim -y

sudo apt install firewalld -y 

sudo systemctl start firewalld
sudo systemctl enable firewalld

Open port 8000 for SSH
sudo firewall-cmd --permanent --add-port=8000/tcp
sudo firewall-cmd --reload

#
# Install all docker apts we need:
#
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(lsb_release -cs)
Architectures: $(dpkg --print-architecture)
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# Installing all needed docker packages
sudo apt update

sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y 

sudo systemctl start docker --now

# Upgrading system. 

# uncomment for production!!!!
# sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y 






# Build Docker image
echo "Building socket-listener Docker image..."
docker build -t socket-listener:latest ./docker

# Setup Docker Volume directory for persistence
DATA_DIR="/opt/socket-listener/data"
mkdir -p "$DATA_DIR"
chown -R :"$Chas_Students" "/opt/socket-listener"
chmod -R 775 "/opt/socket-listener"

# Setup Systemd Service
echo "Installing socket-listener service..."
sudo cp ./docker/socket-listener.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable socket-listener.service
sudo systemctl start socket-listener.service





# Download and enable ssh
sudo apt install openssh-server -y 

sudo systemctl enable ssh.service --now

sudo ufw disable 

# sudo systemctl enable ssh.socket --now
# Modern way, for ssh connections but let's use ssh.service for now
#
#
echo
echo "Anton's part done :)"
echo

