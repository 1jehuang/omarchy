#!/bin/bash

# Copy over Omarchy configs (excluding Hyprland), then ensure Niri config is present
mkdir -p ~/.config
(
  cd ~/.local/share/omarchy/config
  tar --exclude='hypr' -cf - .
) | (
  cd ~/.config
  tar -xf -
)

# Ensure Niri config exists (can be refreshed later)
mkdir -p ~/.config/niri
[ -f ~/.config/niri/config.kdl ] || cp -f ~/.local/share/omarchy/config/niri/config.kdl ~/.config/niri/config.kdl

# Use default bashrc from Omarchy
cp ~/.local/share/omarchy/default/bashrc ~/.bashrc
