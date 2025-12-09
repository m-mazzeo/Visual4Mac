#!/bin/sh

SCRIPTDIR=$(cd $(dirname $0); pwd)

if [ ! -d "./realworkspace" ]; then
    mkdir ./realworkspace
fi

if [ ! -d "dotfiles/home/Visual_Paradigm_for_UML_11.0" ]; then
    printf "Inserisci il nome utente per il sito del prof: " && read USERNAME
    printf "Inserisci la password per il sito del prof: " && read -s PASSWORD
    
    wget --continue --user="$USERNAME" --password="$PASSWORD" \
        "https://docenti.ing.unipi.it/m.cimino/_sw/VP4UML_Linux_64bit_NoInstall_11_0.tar.gz" \
        -O VP4UML_Linux_64bit_NoInstall_11_0.tar.gz

    tar -xvzf VP4UML_Linux_64bit_NoInstall_11_0.tar.gz
    mv Visual_Paradigm_for_UML_11.0 dotfiles/home/
fi

if [ "$(which docker)" == "" ]; then
    printf "Docker non è installato. Installa la versione desktop e riprova.\n"
    exit 1
fi

if [ "$(docker ps -a | grep Visual4Mac)" == "" ]; then
    docker build -t visual4mac "$SCRIPTDIR" || exit 1
fi

docker run -d --name Visual4Mac \
    -v ./realworkspace:/home/VP4UML/realworkspace \
    -p 5901:5901 \
    visual4mac
