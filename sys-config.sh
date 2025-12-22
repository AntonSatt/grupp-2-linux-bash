#!/bin/bash

chmod +x second_script.sh
chmod +x sshd_config_setup.sh


Chas_Students="group_users"
Users_List=("Anton" "Emil" "Morad" "Umaporn" "Azal" "Carmen")
Shared_Folder="/opt/$Chas_Students/Shared_folder"

groupadd $Chas_Students

# Ger gruppen sudo rättigheter utan lösenord
echo "%$Chas_Students ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

for user in "${Users_List[@]}"; do
    # Skapar användare och lägger till dem i rätt grupp
    useradd -mg $Chas_Students "$user"
    usermod -aG sudo "$user"

    # Frågar efter lösenord och sätter det till användaren
    echo "Set password for user: $user"
    read -sr password
    echo "$user:$password" | chpasswd

    # Tvingar användaren att byta lösenord vid första inloggning
    passwd -e "$user"
    echo "User $user created and password set."
done
# Skapar delad mapp och sätter rättigheter.
mkdir -p $Shared_Folder
chown :$Chas_Students $Shared_Folder
# 2770 ger läs, skriv och kör rättigheter till ägare och grupp
chmod 2770 $Shared_Folder

# Runs second script
./second_script.sh

Add users to docker group after docker is installed
for user in "${Users_List[@]}"; do
    usermod -aG docker "$user"
    echo "User $user added to docker group."
done

# Runs third script
./sshd_config_setup.sh


