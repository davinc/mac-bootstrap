#!/bin/bash

# Each entry: "label::command"
installs=(
  "Xcode Command Line Tools::xcode-select --install"
  "Homebrew::/bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
  "Oh My Zsh::sh -c \"\$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\""
  "zsh-autosuggestions (brew formula)::brew install zsh-autosuggestions && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  "Raycast (cask)::brew install --cask raycast"
  "Zed (cask)::brew install --cask zed"
  "IntelliJ IDEA (cask)::brew install --cask intellij-idea"
  "Shottr (cask)::brew install --cask shottr"
  "LinearMouse (cask)::brew install --cask linearmouse"
  "Orbstack (cask)::brew install --cask orbstack"
  "Sequel Ace (cask)::brew install --cask sequel-ace"
  "RapidAPI (cask)::brew install --cask rapidapi"
  "Pearcleaner (cask)::brew install --cask pearcleaner"
  "1Password (cask)::brew install --cask 1password"
  "Viscosity (cask)::brew install --cask viscosity"
  "CloudMounter (cask)::brew install --cask cloudmounter"
  "VLC (cask)::brew install --cask vlc"
  "ImageOptim (cask)::brew install --cask imageoptim"
  "Transmission (cask)::brew install --cask transmission"
  "WhatsApp (cask)::brew install --cask whatsapp"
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
