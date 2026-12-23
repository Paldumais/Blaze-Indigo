# Blaze Indigo

A modern dark theme combining Natural Indigo surfaces with Blaze Orange accents, warm syntax highlighting, and crisp typography.

![Illustrated Blaze Indigo desktop with the Afterglow wallpaper, Neovim and a terminal](preview.png)

**Omarchy 4.6.2 · Hyprland 0.57.2**  
Two original 3200 × 1800 wallpapers are included. Afterglow layers mountain silhouettes against a setting sun. Tidal uses fine indigo contours.

## Install the full theme

Download and extract the [source archive](https://github.com/Paldumais/Blaze-Indigo/archive/refs/heads/main.zip). Review the Lua files and terminal profiles. From inside the extracted folder, run the following for a fresh install. The command stops if the destination already exists.

```bash
dest="$HOME/.config/omarchy/themes/blaze-indigo"
mkdir -p "$HOME/.config/omarchy/themes" &&
  mkdir "$dest" &&
  cp -R ./* "$dest/" &&
  omarchy-theme-set blaze-indigo
```

For an upgrade, first move the previous folder outside the themes directory. Restart Neovim to load the LazyVim spec and allow Aether v3 to install. To switch back, run `omarchy-theme-set tokyo-night` or select your previous theme.

## Standard Git install

```bash
omarchy-theme-install https://github.com/Paldumais/Blaze-Indigo
```

Omarchy 4.6.2 filters Lua and terminal profiles from Git-installed themes. This route keeps the palette, border gradient, shell and wallpapers. Omarchy generates its own compositor, editor and terminal files. Use the reviewed local installation for custom blur, shadows, editor overrides and orange cursors.

## Desktop integration

- The native bar, launcher, notifications and lock screen use `shell.toml`. Standalone Waybar, Walker, Mako and Hyprlock profiles are optional and require separate application configuration.
- Omarchy discovers both wallpapers in `backgrounds/`. Use the background picker to change them. Hyprland uses a solid #001D29 fallback before wallpaper startup.
- The theme preserves Omarchy animation and window rules. Enable Glassy windows for translucent application surfaces. Omarchy performance settings and user overrides can supersede blur settings.
- Dark mode selects Adwaita-dark and Adwaita GTK icons. Omarchy colors supported icon sets separately. The optional `gtk.css` can be imported manually. It is independent of the native theme switcher.
- The requested translucent inactive border and dark red failure ring are intentionally low contrast. The lock screen includes readable error text. ANSI black is intended for fills.

## Compatibility checks

Checked the [Hyprland 0.57.2 configuration definitions](https://github.com/hyprwm/Hyprland/tree/v0.57.2/src/config) and rendered the [Omarchy 4.6.2 templates](https://github.com/basecamp/omarchy/tree/v4.6.2/default/themed) with both staging paths. The preview is a design mockup. Live compositor and application behavior remain untested.
