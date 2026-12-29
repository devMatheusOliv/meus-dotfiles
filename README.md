# 🍎 meus-dotfiles

![Fedora](https://img.shields.io/badge/Fedora-45-51A2DA?style=flat&logo=fedora&logoColor=white)
![GNOME](https://img.shields.io/badge/GNOME-51-4A86CF?style=flat&logo=gnome&logoColor=white)
![Fish](https://img.shields.io/badge/shell-fish-4aae46?style=flat)

[Capturas do desktop](screenshots/)

Meu setup de GNOME com visual estilo macOS, guardado pra restaurar em qualquer distro
(Fedora, CachyOS, Arch).

---

## Como avaliar

Compare a configuração do seu ambiente com os arquivos deste repositório antes de copiar qualquer ajuste. Teste uma mudança por vez em um perfil separado.

## ✨ O que tem aqui

- 🎨 **Tema:** MacTahoe-Dark (GTK), ícones WhiteSur, cursor Future-cyan
- 🧩 **Extensões:** Blur my Shell, Glidedock, Tiling Shell, Vitals, Caffeine, Weather O'Clock, Desktop Widgets e mais
- 🐟 **Terminal:** Ghostty + Fish + Fastfetch
- 🎬 **Apps:** configs do MPV e GTK
- 🖼️ **Wallpapers** que eu uso

## 🚀 Instalar

```bash
git clone https://github.com/devMatheusOliv/meus-dotfiles
cd meus-dotfiles
./install.sh
```

O `install.sh` copia os configs para `~/.config` e carrega o dconf, trocando `@HOME@` pelo seu `$HOME`.

> ⚠️ Antes de rodar, instala o tema, os ícones e o cursor (eles não estão no repo, pesam muito):
> [MacTahoe GTK](https://github.com/vinceliuice/MacTahoe-gtk-theme) ·
> [WhiteSur icons](https://github.com/vinceliuice/WhiteSur-icon-theme) ·
> Future-cyan cursors

## 📁 Estrutura

| Pasta / arquivo | O que é |
|---|---|
| `install.sh` | restaura configs e dconf (usa `@HOME@` -> `$HOME`) |
| `gnome-settings.dconf` | configurações do GNOME (tema, dock, atalhos, extensões) |
| `arquivos/extensoes/` | extensões do GNOME Shell |
| `config/` | configs de apps (fastfetch, mpv, gtk, Ghostty) |
| `fish/` | config do Fish |
| `wallpapers/` | papéis de parede |
| `flatpaks.txt` | lista de Flatpaks |
| `pacotes-fedora.txt` | pacotes instalados no Fedora (referência) |
| `pacotes-arch.txt` | pacotes instalados no Arch (referência) |
| `sistema/` | arquivos de `/etc` (sysctl, udev, zram, PAM do sudo) |

## 🔄 Atualizar o backup

```bash
dconf dump / | sed "s#$HOME#@HOME@#g" > gnome-settings.dconf
gnome-extensions list --enabled > extensoes-ativas.txt
flatpak list --app --columns=application > flatpaks.txt
pacman -Qqe > pacotes-arch.txt
git add . && git commit -m "atualiza dotfiles" && git push
```

## 📝 Notas

- Os caminhos do usuário aparecem como `@HOME@` no dconf e nos configs. Use sempre o `install.sh`, não `dconf load` direto.
- Nunca subir: `discord/`, `gh/`, `goa-1.0/`, `mozilla/` (tokens e dados pessoais).
