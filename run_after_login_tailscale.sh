#!/bin/bash

if ! command -v tailscale >/dev/null 2>&1; then
	exit 0
fi

if ! systemctl is-active --quiet tailscaled.service; then
	echo "Tailscale is installed but its daemon is not running. Skipping login check."
	exit 0
fi

if tailscale ip >/dev/null 2>&1; then
	echo "Tailscale is already connected."
	tailscale ip
else
	sudo tailscale up
fi
