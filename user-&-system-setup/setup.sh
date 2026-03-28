#!/bin/bash

DISTRIBUTION=$(cat /etc/os-release | grep ID_LIKE= | cut -d'=' -f2)
USERNAME="admin"

execution_status()
{
    if [ $? -eq 0 ]
    then
        echo "Successfully done $1"
    else
        echo "Failed at $1"
    fi
}

create_user(){
    echo "Creating a user for you: admin"
    echo "Echo creating user with default password [admin1234]"
    sudo useradd -m $USERNAME
    echo -e "admin1234\nadmin1234" | sudo -S passwd $USERNAME
    execution_status "User creation"
}

privilages(){
    sudo cd /etc/sudoers.d/
    sudo cp * /etc/sudoers.d/$USERNAME
    sed -i "s/ec2-user/$USERNAME/g" /etc/sudoers.d/$USERNAME
    execution_status "Privilages"
}

main(){
    if [ $DISTRIBUTION == "Debian" ]
    then
        sudo apt update -y &>> /dev/null
        sudo apt upgrade -y &>> /dev/null
        sudo apt install -y curl wget git &>> /dev/null
        execution_status "Updatation and Installation on Debian"

    elif [ $DISTRIBUTION == "Fedora" ]
    then
        sudo dnf update -y &>> /dev/null
        execution_status "Updatation and Installation on Fedora"
        
    elif [ $DISTRIBUTION == "Arch" ]
    then
        sudo pacman -Syu --noconfirm &>> /dev/null
        execution_status "Updatation and Installation on Arch"

    else
        sudo dnf update -y &>> /dev/null
        execution_status "Updatation and Installation on Unknown Distribution"
    fi

    create_user

    privilages
}

main

