#!/bin/bash

#Script pour la configuration de /data et /home

#Pour /data
#Ajouter cette ligne à la fin de fichier /etc/fstab
if grep -q "/dev/nvme0n1p6 /data ext4 usrquota,grpquota 0 2" /etc/fstab
then
 : #rien à faire
else
echo -e "/dev/nvme0n1p6 /data ext4 usrquota,grpquota 0 2" >> /etc/fstab
fi

mount -o remount /data
systemctl daemon-reload
quotacheck -cug /data
quotaon /data
#Pour Utilisateurs

nbr_user=$(sudo grep /bin/bash /etc/passwd | grep -v root | wc -l)
for (( i = 1 ; i <= nbr_user ; i++ ))
do 
user=$(grep /bin/bash /etc/passwd | grep -v root | awk -F: '{ print $1 }' | awk "NR==$i")
setquota -u "$user" 0 0 80 100 /data
done
#7jours = 604800 secondes
setquota -t 0 604800 /data

#Pour groupes
nbr_group=$(awk -F: '$3 >= 1000 && $3 < 65534' /etc/group | wc -l)
for (( j = 1 ; j <= nbr_group ; j++ ))
do
group=$(awk -F: '$3 >= 1000 && $3 < 65534 { print $1 }' /etc/group | awk "NR==$j")
setquota -g "$group" 0 0 80 100 /data
done
setquota -t -g 0 604800 /data




#Pour /home
#Ajouter cette ligne à la fin de fichier /etc/fstab
if grep -q "/dev/nvme0n1p6 /home ext4 usrquota 0 2" /etc/fstab
then
 : #rien à faire
else
echo -e "/dev/nvme0n1p6 /home ext4 usrquota 0 2" >> /etc/fstab
fi

mount -o remount /home
systemctl daemon-reload
quotacheck -cu /home
quotaon /home

nbr_user=$(sudo grep /bin/bash /etc/passwd | grep -v root | wc -l)
for (( i = 1 ; i <= nbr_user ; i++ ))
do 
user=$(grep /bin/bash /etc/passwd | grep -v root | awk -F: '{ print $1 }' | awk "NR==$i")
setquota -u "$user" 500 700 0 0 /home
done

setquota -t 0 604800 /home

