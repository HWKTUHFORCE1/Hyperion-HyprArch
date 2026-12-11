
#!/usr/bin/env bash
# shellcheck disable=SC2034

# ==========================================
# HYPERION HYPRARCH ISO PROFILE
# Maintainer: HWKTUHDEVS
# ==========================================

# ISO identity
iso_name="Hyperion"
iso_label="HYPERION_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="HWKTUHDEVS"
iso_application="Hyperion HyprArch Live/Rescue ISO"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"

# Architecture and installation
install_dir="arch"
arch="x86_64"
buildmodes=('iso')

# BIOS and UEFI boot
bootmodes=(
    'bios.syslinux'
    'uefi.systemd-boot'
)

# Pacman configuration
pacman_conf="pacman.conf"

# SquashFS configuration
airootfs_image_type="squashfs"
airootfs_image_tool_options=(
    '-comp' 'xz'
    '-Xbcj' 'x86'
    '-b' '1M'
    '-Xdict-size' '1M'
)

# Bootstrap compression
bootstrap_tarball_compression=(
    'zstd'
    '-c'
    '-T0'
    '--auto-threads=logical'
    '--long'
    '-19'
)

# Live environment file permissions
file_permissions=(
    ["/etc/shadow"]="0:0:400"
    ["/etc/gshadow"]="0:0:400"
    ["/etc/sudoers"]="0:0:440"

    ["/root"]="0:0:750"
    ["/root/.automated_script.sh"]="0:0:755"
    ["/root/.gnupg"]="0:0:700"

    # Archiso utilities
    ["/usr/local/bin/choose-mirror"]="0:0:755"
    ["/usr/local/bin/Installation_guide"]="0:0:755"
    ["/usr/local/bin/livecd-sound"]="0:0:755"

    # Hyperion installer
    ["/usr/local/bin/hyperion-install"]="0:0:755"
)
