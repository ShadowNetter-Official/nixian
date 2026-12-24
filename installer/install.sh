#!/bin/bash

echo "installing packages..."

sudo apt update
sudo apt upgrade

xargs -a apt_packages -d '\n' sudo apt install -y
xargs -a nix_packages -d '\n' -I {} nix profile add nixpkgs#{}
xargs -a flake_packages -d '\n' nix profile add

cp -r ../bin $HOME/bin 
chmod +x $HOME/bin/*

rustup default stable
git clone https://github.com/YaLTeR/niri.git
cd niri
cargo deb
sudo dpkg -i target/debian/niri_25.5.1-1_amd64.deb
sudo apt install -f
cd ..
rm -rf niri

cargo install cargo-deb

echo "done"
echo "copying config files..."

mkdir $HOME/.config

xargs -a config_dirs -d '\n' -I {} cp -r ../{} $HOME/.config/
chmod +x $HOME/.config/theme_changer/*.sh

cp ../.bash* $HOME/
cp ../profile $HOME/

sudo cp ../ly/config.lua /etc/ly/

sudo mkdir /boot/grub/themes
sudo cp -r ../grub/sayori_grub_theme/ /boot/grub/themes/sayori_grub_theme
sudo echo 'GRUB_THEME="/boot/grub/themes/sayori_grub_theme/theme.txt"' >> /etc/default/grub
sudo update-grub

sudo echo "build-users-group = nixbld" > /etc/nix/nix.conf
sudo echo "extra-experimental-features = nix-command flakes" >> /etc/nix/nix.conf

sudo echo "nameserver 1.1.1.1" > /etc/resolv.conf
sudo echo "nameserver 8.8.8.8" >> /etc/resolv.conf

cp -r ../wallpapers $HOME/wallpapers

echo "done"

# todo finish

echo "What you should do now:"

echo "install fonts with font-manager (JetBrains Mono Nerd Font; Iosevka Nerd Font Mono)"

echo "adjust font size: kitty, dunst, dmenu, waybar"
echo "adjust network interface: waybar"
echo "adjust battery: waybar, ly"
echo "adjust monitor: niri"
echo "adjust width/height: waybar, matuwall"

echo "reboot"
