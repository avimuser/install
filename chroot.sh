#!/usr/bin/env bash

set -euo pipefail

ln -sf /usr/share/zoneinfo/Asia/Kolkata /etc/localtime
hwclock --systohc
echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen
locale-gen
echo "LANG=en_US.UTF-8" > /etc/locale.conf
echo "KEYMAP=us" > /etc/vconsole.conf
echo "cached" > /etc/hostname
systemctl enable NetworkManager
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=cached
grub-mkconfig -o /boot/grub/grub.cfg
useradd -mG wheel avimuser
echo "%wheel ALL=(ALL:ALL) ALL" >> /etc/sudoers
clear
passwd
passwd avimuser
