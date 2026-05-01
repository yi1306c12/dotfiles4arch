#!/bin/bash

sudo pacman -S --noconfirm \
	git \
	github-cli

if gh auth status >/dev/null 2>&1; then
	gh auth status
else
	gh auth login
fi

gh auth setup-git
