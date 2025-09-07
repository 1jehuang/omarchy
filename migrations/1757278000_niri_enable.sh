#!/bin/bash

echo "Enable Niri session and refresh Niri config"

# Install Niri-related packages if missing (idempotent via pacman)
sudo pacman -S --noconfirm --needed niri swaybg swayidle swaylock mako xdg-desktop-portal-wlr

# Refresh Niri config into ~/.config/niri/config.kdl
if command -v omarchy-refresh-niri &>/dev/null; then
  omarchy-refresh-niri
else
  echo "omarchy-refresh-niri helper not found; copying config directly"
  mkdir -p "$HOME/.config/niri"
  cp -f "$HOME/.local/share/omarchy/config/niri/config.kdl" "$HOME/.config/niri/config.kdl"
fi

# Ensure helper scripts are executable
OMARCHY_PATH="$HOME/.local/share/omarchy"
chmod +x "$OMARCHY_PATH/bin/omarchy-refresh-niri" 2>/dev/null || true
chmod +x "$OMARCHY_PATH/bin/omarchy-waybar-niri-workspaces" 2>/dev/null || true

# Switch seamless login to start Niri via UWSM if the service exists
SERVICE_PATH="/etc/systemd/system/omarchy-seamless-login.service"
if [ -f "$SERVICE_PATH" ]; then
  if grep -q "hyprland.desktop" "$SERVICE_PATH"; then
    echo "Switching ExecStart to use niri.desktop in seamless-login service"
    sudo sed -i 's/hyprland\.desktop/niri.desktop/' "$SERVICE_PATH"
    sudo systemctl daemon-reload
    echo "Niri will start next reboot, or run: sudo systemctl restart omarchy-seamless-login.service"
  fi
fi

echo "Niri port baseline in place. Consider adapting Waybar workspaces for Niri."
