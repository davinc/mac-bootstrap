#!/bin/bash

# Each entry: "label::command"
installs=(
  "Xcode Command Line Tools::xcode-select --install"
  "Homebrew::/bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
  "Oh My Zsh::sh -c \"\$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\""
  "zsh-autosuggestions (brew formula)::brew install zsh-autosuggestions && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  "Visual Studio Code (cask)::brew install --cask visual-studio-code"
  "1Password (cask)::brew install --cask 1password"
  "Viscosity (cask)::brew install --cask viscosity"
  "Sequel Ace (cask)::brew install --cask sequel-ace"
  "RapidAPI (cask)::brew install --cask rapidapi"
  "Sketch (cask)::brew install --cask sketch"
  "Firefox (cask)::brew install --cask firefox"
  "Microsoft Edge (cask)::brew install --cask microsoft-edge"
  "CloudMounter (cask)::brew install --cask cloudmounter"
  "Zoom (cask)::brew install --cask zoom"
  "Pearcleaner (cask)::brew install --cask pearcleaner"
  "WhatsApp (cask)::brew install --cask whatsapp"
  "VLC (cask)::brew install --cask vlc"
  "Raspberry Pi Imager (cask)::brew install --cask raspberry-pi-imager"
  "Obsidian (cask)::brew install --cask obsidian"
  "Signal (cask)::brew install --cask signal"
  "ImageOptim (cask)::brew install --cask imageoptim"
  "Transmission (cask)::brew install --cask transmission"
  "Shottr (cask)::brew install --cask shottr"
)

echo
echo "🚀 This script will help you install developer tools and apps."
echo "Press 'y' to install, or any other key to skip."
echo

for entry in "${installs[@]}"; do
  label="${entry%%::*}"
  cmd="${entry##*::}"

  read -p "Do you want to install $label? (y/N): " choice
  if [[ "$choice" =~ ^[Yy]$ ]]; then
    echo "Installing $label..."
    eval "$cmd"
    echo "$label installation completed (if available)."
  else
    echo "Skipping $label."
  fi
  echo
done

echo "✅ All installations complete!"
