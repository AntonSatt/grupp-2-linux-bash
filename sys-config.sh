!#/bin/bash

Chas_Students="group_users"
Users_List=("Anton" "Emil" "Morad" "Umaporn" "Azal" "Carmen")
groupadd $Chas_Students
useradd -mg $Chas_Students $Users_List
Shared_Folder=/opt/$Chas_Students
mkdir $Shared_Folder
chown :$Chas_Students $Shared_Folder
chmod 770 $Shared_Folder