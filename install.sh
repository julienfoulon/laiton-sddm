#!/usr/bin/env sh
set -eu

THEME_DIR="/usr/share/sddm/themes/laiton-sddm"
CONFIG_DIR="/etc/sddm.conf.d"
THEME_CONFIG_FILE="${CONFIG_DIR}/20-theme.conf"

if [ "$(id -u)" -ne 0 ]; then
    printf 'This script must be run as root. Use: sudo ./install.sh\n' >&2
    exit 1
fi

mkdir -p "${THEME_DIR}"
cp Main.qml metadata.desktop theme.conf "${THEME_DIR}/"

rm -rf "${THEME_DIR}/assets"
cp -R assets "${THEME_DIR}/"

rm -rf "${THEME_DIR}/components"
cp -R components "${THEME_DIR}/"

mkdir -p "${CONFIG_DIR}"
cat > "${THEME_CONFIG_FILE}" <<'EOF'
[Theme]
Current=laiton-sddm
EOF

printf 'Installed theme to %s\n' "${THEME_DIR}"
printf 'Activated SDDM theme in %s\n' "${THEME_CONFIG_FILE}"
