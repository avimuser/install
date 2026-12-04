#!/usr/bin/env bash

set -euo pipefail

BOOT=/dev/nvme0n1p5
ROOT=/dev/nvme0n1p6

mkfs.ext4 -F "${ROOT}"
mkfs.fat -F 32 "${BOOT}"

mount "${ROOT}" /mnt
mount "${BOOT}" /mnt/boot -m

file="/etc/pacman.conf"

cat cachyrepos.conf > "$file.tmp"
cat "$file" >> "$file.tmp"
mv "$file.tmp" "$file"

cachyos-rate-mirrors
pacman -Scc --noconfirm
pacman -Sy --noconfirm
pacstrap -K /mnt base neovim cachyos-keyring cachyos-mirrorlist cachyos-v3-mirrorlist cachyos-v4-mirrorlist sudo networkmanager linux-cachyos linux-firmware cachyos-settings cachyos-rate-mirrors amd-ucode grub efibootmgr os-prober --noconfirm

cp /etc/pacman.conf /mnt/etc/pacman.conf
genfstab -U /mnt >> /mnt/etc/fstab

cp chroot.sh /mnt
arch-chroot /mnt bash chroot.sh
rm /mnt/chroot.sh

umount -R /mnt
