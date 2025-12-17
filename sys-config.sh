#!/bin/bash

Chas_Students="group_users"
Users_List=("Anton" "Emil" "Morad" "Umaporn" "Azal" "Carmen")
groupadd $Chas_Students
useradd -mg $Chas_Students $Users_List
mkdir /opt/$Chas_Students/Shared_folder
chown :$Chas_Students /opt/$Chas_Students/Shared_folder
chmod 770 /opt/$Chas_Students/Shared_folder