#!/usr/bin/env bash
# Prepares a Mac for running Warframe through Sikarugir. Graphical steps are in README.md.
# UNTESTED as a script: written from a manual run. Read it before running it.
set -u

NEEDED_GB=65
MSI_URL="https://content.warframe.com/Warframe.msi"
MSI_PATH="$HOME/Downloads/Warframe.msi"

if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
  echo "This needs an Apple Silicon Mac." >&2
  exit 1
fi

free_kb=$(df -k / | awk 'NR==2 {print $4}')
free_gb=$((free_kb / 1024 / 1024))
echo "Free disk space: ${free_gb} GB (want ${NEEDED_GB} GB or more)"
if [ "$free_gb" -lt "$NEEDED_GB" ]; then
  echo "Free up more space first, or the Warframe launcher will refuse to download." >&2
  exit 1
fi

if ! /usr/bin/pgrep -q oahd; then
  echo "Installing Rosetta 2 (may ask for your password)..."
  softwareupdate --install-rosetta --agree-to-license
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh" >&2
  exit 1
fi

if [ ! -d "/Applications/Sikarugir Creator.app" ]; then
  brew install --cask Sikarugir-App/sikarugir/sikarugir
fi

if [ ! -f "$MSI_PATH" ]; then
  echo "Downloading the official installer to $MSI_PATH"
  curl -L --fail -o "$MSI_PATH" "$MSI_URL" || { echo "Download failed. Get Warframe.msi from warframe.com." >&2; exit 1; }
fi

cat <<EOF

Done with the automatic part. Continue with "Manual steps" in README.md:
  1. Open Sikarugir Creator, download the template and engine WS12WineSikarugir10.0_8, create a wrapper named Warframe.
  2. winecfg > Libraries: disable dwrite.
  3. Wine cmd: msiexec /i "Z:\\Users\\$USER\\Downloads\\Warframe.msi"
  4. Set the Windows app to the Launcher.exe path, then Test Run.
EOF
