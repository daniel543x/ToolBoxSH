#!/bin/bash

# <------------------------->
# ToolBoxSH Script
# Author: daniel543x
# <------------------------->

set -e

#  <----- Helped function ----->

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
ORANGE='\033[38;5;216m'
NC='\033[0m'

# Printing function
info()
{
    echo -e "${BLUE}[INFO]: $1${NC}"
}

warrning()
{
    echo -e "${ORANGE}[WARRNING]: $1${NC}"
}

error()
{
    echo -e "${RED}[ERROR]: $1${NC}" && exit
}

success()
{
    echo -e "${GREEN}[SUCCESS]: $1${NC}"
}

welcome()
{
    echo ""
    echo "   █████████████                 ████  ███████████                         ████████  █████   █████ "
    echo "   ░█░░░███░░░█                  ░░███ ░░███░░░░░███                      ███░░░░░███░░███   ░░███ "
    echo "   ░   ░███  ░   ██████   ██████  ░███  ░███    ░███  ██████  █████ █████░███    ░░░  ░███    ░███ "
    echo "       ░███     ███░░███ ███░░███ ░███  ░██████████  ███░░███░░███ ░░███ ░░█████████  ░███████████ "
    echo "       ░███    ░███ ░███░███ ░███ ░███  ░███░░░░░███░███ ░███ ░░░█████░   ░░░░░░░░███ ░███░░░░░███ "
    echo "       ░███    ░███ ░███░███ ░███ ░███  ░███    ░███░███ ░███  ███░░░███  ███    ░███ ░███    ░███ "
    echo "       █████   ░░██████ ░░██████  █████ ███████████ ░░██████  █████ █████░░█████████  █████   █████"
    echo "      ░░░░░     ░░░░░░   ░░░░░░  ░░░░░ ░░░░░░░░░░░   ░░░░░░  ░░░░░ ░░░░░  ░░░░░░░░░  ░░░░░   ░░░░░ "
    echo ""
    echo "This script will:"
    echo "- install: bTop, FastFetch, VIM, Zoxide"
    echo "- add Nerd Fonts"
    echo "- add configuration files for bash, vim and fastfetch"
}

# <----- Global Variable ----->

# <----- Working function ----->

install_nerd_fonts()
{
    info "Installing Nerd Fonts."

    FONT_DIR="$HOME/.local/share/fonts/"
    mkdir -p "$FONT_DIR" ||error "Can't create fonts directory."

    FONT_ZIP="Meslo.zip"
    FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/${FONT_ZIP}"


    mkdir -p "/tmp/fonts" ||error "Can't create temp directory for download Nerd Fonts."
    curl -fLo "/tmp/fonts/${FONT_ZIP}" "$FONT_URL" || error "Can't download Nerd Fonts."
    unzip -o "/tmp/fonts/${FONT_ZIP}" -d "$FONT_DIR" "*.ttf"
    rm -r /tmp/fonts/

    success "Nerd Fonts installed."
}

download_config_files()
{
    info "Installing Config Files."

    # Files base URL
    REPO_URL_FILES="https://raw.githubusercontent.com/daniel543x/ToolBoxSH/refs/heads/main/configs/"

    curl -fLo "$HOME/.bashrc" "${REPO_URL_FILES}bashrc" &> /dev/null && \
        info "Added config for bash." \
        ||warrning "Failed to add config for bash."

    curl -fLo "$HOME/.vimrc" "${REPO_URL_FILES}vimrc" &> /dev/null && \
        info "Added config for vim." \
        ||warrning "Failed to add config for vim.."

    mkdir -p "$HOME/.config/fastfetch/"
    curl -fLo "$HOME/.config/fastfetch/config.jsonc" "${REPO_URL_FILES}fastfetch" &> /dev/null && \
        info "Added config for fastfetch." \
        ||warrning "Failed to add config for fastfetch."
}

install_system_pack ()
{
    echo "Please enter the passowrd to install the packages."
    sudo sleep 1
    info "Installing system packages."

    sudo dnf install unzip -y &> /dev/null && success "Instaled UnZip." \
        || warrning "Can't install UnZip."

    sudo dnf install zoxide -y &> /dev/null && success "Instaled Zoxide." \
        || warrning "Can't install Zoxide."

    sudo dnf install vim -y &> /dev/null && success "Instaled VIM." \
        || warrning "Can't install VIM."

    sudo dnf install fastfetch -y &> /dev/null && success "Instaled FastFetch." \
        || warrning "Can't install FastFetch."

    sudo dnf install btop -y &> /dev/null && success "Instaled bTop." \
        || warrning "Can't install bTop."
}

install_vim_plug_manager()
{
    info "Installing \"vim-plug\""
    mkdir -p "$HOME/.vim/autoload/"gi
    curl -fLo "$HOME/.vim/autoload/plug.vim" "https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim" \
    && success "Instaled \"vim-plug\"." \
    || warrning "Can't install \"vim-plug\"."
}

main()
{
    welcome
    install_system_pack
    install_nerd_fonts
    download_config_files
    install_vim_plug_manager
    echo "That all. Have a nice one!"
}

main
