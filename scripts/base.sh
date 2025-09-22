#!/bin/sh

. ./scripts/_utils.sh

# ------------------------------------------------------------------------------
e_message "Instalando prerequisitos y configs default"
# ------------------------------------------------------------------------------

e_pending "Autohiding Dock"
defaults write com.apple.dock autohide -boolean true
killall Dock

# Instalar las xcode cli tools
if ! has_command "xcode-select"; then
    e_pending "Installing xcode-select (CLI tools)"
    xcode-select --install
    test_command "xcode-select"
fi

# Instalar brew
if ! has_command "brew"; then
    e_pending "Installing brew (Homebrew)"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if has_arm64; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    source ~/.zprofile
    brew doctor
    test_command "brew"
fi

