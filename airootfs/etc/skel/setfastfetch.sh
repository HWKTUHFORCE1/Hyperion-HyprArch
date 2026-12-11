#!/usr/bin/env bash
# setfastfetch.sh: installs the Hyperion fastfetch config as the default one.
# Drop this file in /etc/skel, then run it once as your user:  bash ~/setfastfetch.sh
# It writes ~/.config/fastfetch/config.jsonc, which fastfetch loads by default.
set -euo pipefail

cfg_dir="${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch"
cfg="$cfg_dir/config.jsonc"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

cat >"$tmp" <<'HYPERION_FASTFETCH_EOF'
//   _____ _____ _____ _____ _____ _____ _____ _____ _____ 
//  |   __|  _  |   __|_   _|   __|   __|_   _|     |  |  |
//  |   __|     |__   | | | |   __|   __| | | |   --|     |
//  |__|  |__|__|_____| |_| |__|  |_____| |_| |_____|__|__|  OS
//
//  by Bina


{
    "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
    "logo": {
        "source": "arch_small", // search for logos: fastfetch --list-logos or --print-logos
        "padding": {
	        "top": 1
	},
    },
    "display": {
        "separator": "  "
    },
    "modules": [
	"break",
	"title",
        {
            "type": "os",
            "key": "os    ",
            "keyColor": "33",  // = color3
        },
        {
            "type": "kernel",
            "key": "kernel",
            "keyColor": "33",
        },
        {
            "type": "host",
            "format": "{5} {1}",
            "key": "host  ",
            "keyColor": "33",
        },
        {
            "type": "packages",
            "format": "{} (pacman)",
            "key": "pkgs  ",
            "keyColor": "33",  
        },
        {
            "type": "uptime",
            "format": "{2}h {3}m",
            "key": "uptime",
            "keyColor": "33",
        },
        {
            "type": "memory",
            "key": "memory",
            "keyColor": "33",
        },
        "break",
    ]
}
HYPERION_FASTFETCH_EOF

mkdir -p "$cfg_dir"
if [[ -f $cfg ]] && ! cmp -s "$tmp" "$cfg"; then
    cp -p "$cfg" "$cfg.bak"
    echo "Backed up your existing config to $cfg.bak"
fi
install -m 644 "$tmp" "$cfg"
echo "Fastfetch config installed: $cfg"
command -v fastfetch >/dev/null || echo "Note: fastfetch is not installed (sudo pacman -S fastfetch)."
