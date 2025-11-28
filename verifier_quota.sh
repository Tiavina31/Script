#!/bin/bash

#Script de vérification de quota et envoi d'un mail en cas de dépassement
nbr_user_depasse=$(sudo repquota /data | awk '$0 ~ /\+/' | wc -l)
for (( i = 1 ; i <= nbr_user_depasse ; i++ )) 
do
user=$(sudo repquota data | awk '$0 ~ /\+/' | awk '{ print $1 }')
echo -e "$date \n===> L'utilisateur $user a dépassé le quota dans /data\n" >> /var/mail/root 2>/dev/null 
echo -e "===> Vous avez dépassé la limite quota dans /data\n" >> /var/mail/$user 2>/dev/null
done


nbr_user_depasse=$(sudo repquota /home | awk '$0 ~ /\+/' | wc -l)
for (( i = 1 ; i <= nbr_user_depasse ; i++ )) 
do
user=$(sudo repquota home | awk '$0 ~ /\+/' | awk '{ print $1 }')
echo -e "$date \n===> L'utilisateur $user a dépassé le quota dans /home\n" >> /var/mail/root 2>/dev/null 
echo -e "===> Vous avez dépassé la limite quota dans /home\n" >> /var/mail/$user 2>/dev/null
done

: << 'on'
On dois éditer crontab -e et ajoute ceci à la fin de ligne
 On ajoute 0 8 * * 1 /home/tiavina/linux/verifier_quota.sh 
on