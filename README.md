# rofi config

Minimal rofi setup: material theme with icons enabled for drun and window modes.

## Usage

```
rofi -show drun
rofi -show window
```

Used in i3 on $mod+o (drun) and $mod+Tab (window). Shift+Tab cycles the enabled modes in the order run, drun, ssh, window.

## Install

Clone this repo and run `make install`:

```bash
git clone https://github.com/theBestPatate/rofi.config.git ~/.config/rofi.config
cd ~/.config/rofi.config
make install
```

It backs up an existing ~/.config/rofi/config.rasi to ~/.local/share/rofi/backups before installing into ~/.config/rofi.

Rofi reads its config on every launch, so `make reload` only validates the config.
