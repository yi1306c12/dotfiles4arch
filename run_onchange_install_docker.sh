#!/bin/bash

sudo pacman -S --noconfirm \
    docker \
    docker-compose \
    docker-buildx

sudo systemctl enable --now docker

sudo usermod -aG docker $USER
