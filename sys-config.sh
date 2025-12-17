!#/bin/bash

Group_Name="group_users"
Users_List=("Anton" "Emil" "Morad" "Umaporn" "Azal" "Carmen")
groupadd $Group_Name
useradd -mG $Group_Name $Users_List