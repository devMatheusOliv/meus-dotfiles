#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

# restaura os configs de apps já com o $HOME certo
mkdir -p "$HOME/.config"
cp -r config/* "$HOME/.config/"
mkdir -p "$HOME/.config/fish" && cp -r fish/* "$HOME/.config/fish/"
grep -rIl '@HOME@' "$HOME/.config" 2>/dev/null | xargs -r sed -i "s#@HOME@#$HOME#g"

# carrega o dconf do GNOME com o $HOME certo
sed "s#@HOME@#$HOME#g" gnome-settings.dconf | dconf load /
