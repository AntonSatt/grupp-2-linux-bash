#!/bin/bash

chmod +x second_script.sh
chmod +x sshd_config_setup.sh


Chas_Students="group_users"
Users_List=("Anton" "Emil" "Morad" "Umaporn" "Azal" "Carmen")
Shared_Folder="/opt/$Chas_Students/Shared_folder"

sudo groupadd $Chas_Students

# Ger gruppen sudo rättigheter utan lösenord
sudo sed -i "\$a %$Chas_Students ALL=(ALL) NOPASSWD: ALL" /etc/sudoers

for user in "${Users_List[@]}"; do
    # Skapar användare och lägger till dem i rätt grupp
    sudo useradd -mg $Chas_Students "$user"
    sudo usermod -aG sudo "$user"

    # Frågar efter lösenord och sätter det till användaren
    echo "Set password for user: $user"
    read -sr password
    echo "$user:$password" | sudo chpasswd

    # Tvingar användaren att byta lösenord vid första inloggning
    sudo passwd -e "$user"
    echo "User $user created and password set."
done
# Skapar delad mapp och sätter rättigheter.
sudo mkdir -p $Shared_Folder
sudo chown :$Chas_Students $Shared_Folder
# 2770 ger läs, skriv och kör rättigheter till ägare och grupp
sudo chmod 2770 $Shared_Folder

# Runs second script
./second_script.sh

# Add users to docker group after docker is installed
for user in "${Users_List[@]}"; do
    sudo usermod -aG docker "$user"
    echo "User $user added to docker group."
done

# Runs third script
./sshd_config_setup.sh


# Uma add
# --- Docker Automation (5.3) ---
# 1. Build image
sudo docker build -t socket-listener ./docker

# 2. Prepare persistent directory
sudo mkdir -p /opt/socket-listener/data  # Create a folder for permanent data storage (Persistence). -p means to create subfolders inside if they don't already exist (e.g., create /opt followed by /socket-listener...).
sudo chmod 777 /opt/socket-listener/data # Set permissions to 777 so that Docker containers can write log files to our VM without permission issues (Read/Write/Execute for everyone).

# 3. Setup systemd service
sudo cp ./docker/socket-listener.service /etc/systemd/system/   # Copy service file to systemd directory
sudo systemctl daemon-reload   # Reload systemd to detect the new service
sudo systemctl enable socket-listener --now   # Enable auto-start on boot and start it now

echo "Docker Socket Listener is now automated!"     

# cat /opt/socket-listener/data/messages.log
# echo "Docker Socket Listener is now automated!" | nc localhost 8000
