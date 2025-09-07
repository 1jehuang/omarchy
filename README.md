# Omarchy

Turn a fresh Arch installation into a fully-configured, beautiful, and modern web development system based on Hyprland by running a single command. That's the one-line pitch for Omarchy (like it was for Omakub). No need to write bespoke configs for every essential tool just to get started or to be up on all the latest command-line tools. Omarchy is an opinionated take on what Linux can be at its best.

Read more at [omarchy.org](https://omarchy.org).

## Niri Variant (Experimental)

This fork switches Omarchy to Niri (no Hyprland required).

What’s included:
- Niri config at `~/.local/share/omarchy/config/niri/config.kdl`
- Helper `omarchy-refresh-niri` to sync it into `~/.config/niri/`
- Packages for Niri and companions (swaybg, swayidle, swaylock, mako, xdg-desktop-portal-wlr, wlsunset)
- Login service launches `niri.desktop` via UWSM (plymouth seamless login)
- Waybar configured for Niri modules; a custom fallback module is provided

Notes:
- Hyprland-specific packages and configs are removed from defaults. If you previously installed Omarchy with Hyprland, the Niri migration updates the login service and places Niri configs.
- Waybar uses `niri/workspaces` and `niri/window`; if your Waybar build lacks native Niri modules, switch to `custom/niri-workspaces` in the config.

Quick start for Niri:
1. Run `./install.sh` as usual.
2. Run `bin/omarchy-migrate` and select the migration that enables Niri (ID: 1757278000).
3. Reboot (or `sudo systemctl restart omarchy-seamless-login.service`).

## License

Omarchy is released under the [MIT License](https://opensource.org/licenses/MIT).
