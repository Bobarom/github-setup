#!/bin/bash

echo "Detecting distribution..."
distro=$(grep "^ID=" /etc/os-release | sed 's/ID=//')
echo "Distribution detected: $distro"
echo "Checking if git is installed..."

if [ $(command -v git) = "" ]
then
    read -p "Git not installed, install it now?(y/n) " git_install
    if [ $git_install == "y" ]
    then
        if [ $distro = "arch" ]
        then
            sudo pacman -S git
        elif [ $distro = "ubuntu" ]
        then    
            apt install git
        fi
    else
        echo "Git is required for this setup script"
        exit 1
    fi
fi
