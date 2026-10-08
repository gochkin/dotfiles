#!/bin/sh

# make default editor Neovim
export EDITOR=nvim
export EDITOR=neovide


# set backend priority for GTK apps. THe first backend that is supported by the app will be applied. If no backed that is supported by the app is present, no backend will be applied and the app will not be running.
export GDK_BACKEND=wayland,x11

# Most pure GTK3 apps use wayland by default, but some,
# like Firefox, need the backend to be explicitely selected.
# export LIBVA_DRIVER_NAME=v4l2_request
# export LIBVA_V4L2_REQUEST_VIDEO_PATH=/dev/video1
export GTK_CSD=0

# qt wayland
export QT_QPA_PLATFORM="wayland;xcb"
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1

# configuration for firefox
# export MOZ_ENABLE_WAYLAND=1 # enable wayland for firefox; not needed anymore?
export MOZ_WEBRENDER=1      #
export MOZ_ACCELERATED=1    #
export MOZ_DBUS_REMOTE=1
# export GTK_USE_PORTAL=0     # use kde file chooser; shouldn't be set globally, this variable used only for flatpaks? if needed set per application?

# set default shell and terminal
#export SHELL=/usr/bin/zsh
#export TERM=alacritty

# set default web browser for the terminal apps
export BROWSER=qutebrowser

# sway-launcher-desktop with material icons
export GLYPH_DESKTOP="󰄶 "
export GLYPH_COMMAND="󰆍 "

# configuration for calibre
export CALIBRE_USE_DARK_PALETTE=1

PATH=$PATH:$HOME/scripts

export XDG_CURRENT_DESKTOP=sway


# Set variable for programs to use XDG_HOME_CONFIG

# global XDG BASE configurations
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CONFIG_DIRS="/etc/xdg"

# Spacemacs default dotfiles directory
export spacemacsdir="${XDG_CONFIG_HOME}/spacemacs"

# gnupg
export GNUPGHOME="${XDG_CONFIG_HOME}/gnupg"

# less
export LESSHISTFILE="${XDG_CONFIG_HOME}/less/history"
export LESSKEY="${XDG_CONFIG_HOME}/less/keys"

# gradle
export GRADLE_USER_HOME="${XDG_CONFIG_HOME}/gradle"

# npm
export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME}/npm/config"
export NPM_CONFIG_CACHE="${XDG_CACHE_HOME}/npm"

# nvm
export NVM_DIR="${XDG_DATA_HOME}/nvm"

# cargo
export CARGO_HOME="{$XDG_DATA_HOME}/cargo"

# GTK
export GTK_RC_FILES="{$XDG_CONFIG_HOME}/gtk-1.0/gtkrc"
export GTK2_RC_FILES="{$XDG_CONFIG_HOME}/gtk-2.0/gtkrc"

