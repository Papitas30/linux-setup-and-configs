#!/bin/bash

#Needed if already exists
#rm -rf ~/.bash_profile
#rm -rf ~/.bashrc
#rm -rf ~/.config/micro/bindings.json
#rm -rf ~/.config/micro/settings.json

#Restore stow packages

cd ~/dots/stow
for pkg in */; do
  stow -t $HOME "${pkg%/}"
done

###MANUAL INSTALL

##Librewolf
#Move userchrome.css to proper profile chrome folder

##System Setup
#Restore pacman.conf, autologin.conf
#sudo install -D $HOME/dots/nonstow/pacman.conf /etc/pacman.conf
#sudo install -D $HOME/dots/nonstow/autologin.conf /etc/systemd/system/getty@tty1.service.d/autologin.conf

#Make Sober read symlink config file
#flatpak override --user --filesystem=/home/diego/dots/stow/sober/.var/app/org.vinegarhq.Sober/config/sober/config.json org.vinegarhq.Sober

#COPY PASTE CONTENTS OF ./dots/nonstow/sudoers to /etc/sudoers via 'EDITOR=micro visudo'
#sudo ln -s /home/$(whoami)/.config/micro /root/.config/micro   
