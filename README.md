# GNOME rice

GNOME Shell 50.1 on Wayland: blurred, rounded, tiled, with a 10px gap around maximized windows
(none in fullscreen).

![Desktop with the dock and a floating, blurred terminal](screenshots/desktop.webp)

| Tiled windows | Terminal |
|---|---|
| ![Two windows tiled side by side](screenshots/tiled.webp) | ![Maximized terminal with the gap around it](screenshots/terminal.webp) |

![App grid over the blurred wallpaper](screenshots/app-grid.webp)

## Extensions

| Name | UUID | Version |
|---|---|---|
| Blur my Shell | `blur-my-shell@aunetx` | 80 |
| Open Bar | `openbar@neuromorph` | 49 |
| Just Perfection | `just-perfection-desktop@just-perfection` | 38 |
| Rounded Window Corners Reborn | `rounded-window-corners@fxgn` | 25 |
| Tiling Shell | `tilingshell@ferrarodomenico.com` | 77 |
| Ubuntu Dock | `ubuntu-dock@ubuntu.com` | 105 |
| Dynamic Music Pill | `dynamic-music-pill@andbal` | 71 |
| Search Light | `search-light@icedman.github.com` | 101 |

Included here:

- `maximize-gaps@local`: gap around maximized windows. It sets Tiling Shell's outer gap to 0 while on.

## Apply

    dconf dump /org/gnome/ > ~/gnome-settings-backup.ini
    ./apply.sh

Wallpaper is not included.

## Optional Tiling Shell patch

Remembers resized tiles until logout. From the Tiling Shell 18.0 extension folder:

    patch -p1 < /path/to/patches/tilingshell-18.0-session-resize.patch

## Optional Rounded Window Corners patch

Lets Rounded Window Corners and Blur my Shell's app blur work together. The effect goes on the
window's surface instead of the whole window actor, so the blur is not rendered into an offscreen
buffer. Set Blur my Shell's application corner radius to match the rounded corners radius.
From the extension folder:

    patch -p1 < /path/to/patches/rounded-window-corners-25-blur-compat.patch

## Optional Open Bar patch

Removes the blank space left in the panel by hidden indicators. From the Open Bar extension folder:

    patch -p1 < /path/to/patches/openbar-49-hidden-indicator-gap.patch
