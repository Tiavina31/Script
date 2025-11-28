#!/bin/bash

#Configuration de /etc/hosts
#On doit remplacer "192.168.11.60" par l'adresse IP de serveur local
echo -e "192.168.11.60 www.package.com\n" >> /etc/hosts 

#Configuration de /etc/apt/sources.list
echo -e "Types: deb\nURIs: http://www.package.com\nSuites: ./\nComponents: main\nArchitectures: amd64" >> /etc/apt/sources.list.d/ubuntu.sources