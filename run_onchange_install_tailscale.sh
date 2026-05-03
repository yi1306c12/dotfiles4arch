#!/bin/bash

sudo pacman -S --needed --noconfirm \
	tailscale

sudo systemctl enable --now tailscaled
