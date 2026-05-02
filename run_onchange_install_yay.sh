#!/bin/bash

sudo -v
sudo pacman -S --needed --noconfirm \
	base-devel \
	git

TMP_DIR=$(mktemp -d)
git clone https://aur.archlinux.org/yay-bin.git "$TMP_DIR"
(
	cd "$TMP_DIR"
	makepkg --noconfirm
	sudo pacman -U --noconfirm *.pkg.tar.zst
)
rm -rf "$TMP_DIR"
