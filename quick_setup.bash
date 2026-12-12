#!/usr/bin/env bash
set -euo pipefail

DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/j-waweru/dotfiles.git}"
DOTFILES_DIR="$HOME/dotfiles"

# 1. Core and desktop packages (official Arch repos)
# 1. Core and desktop packages (official Arch repos)
sudo pacman -Syu --needed --noconfirm \
  kitty fish neovim lazygit \
  dolphin gwenview rofi \
  base-devel cmake unzip ninja moreutils gettext curl wget git stow \
  nodejs npm python-pipx rustup \
  wl-clipboard xclip ripgrep findutils fzf btop bat plocate trash-cli \
  xkeyboard-config libxkbcommon \
  okular vlc \
  tar bzip2 gzip xz unrar p7zip \
  ttf-jetbrains-mono


# 2. Configure pipx and Rust toolchain
pipx ensurepath
rustup toolchain install stable
rustup default stable

# 3. Ensure paru (AUR helper) is available
if ! command -v paru >/dev/null 2>&1; then
  tmpdir="$(mktemp -d)"
  trap 'rm -rf "$tmpdir"' EXIT
  git clone https://aur.archlinux.org/paru.git "$tmpdir/paru"
  (cd "$tmpdir/paru" && makepkg -si --noconfirm)
fi

# 4. AUR packages
paru -S --needed --noconfirm \
  ttf-meslo-nerd \
  brave-bin \
  zen-browser-bin \
  yazi-bin \
  xdm-bin \
  google-chrome

# 5. Python CLI tools and Node global language servers/tools
pipx install yt-dlp black
sudo npm install -g tree-sitter-cli pyright

# 6. Rust crates
"$HOME/.cargo/bin/cargo" install marksman asm-lsp

# 7. Clone dotfiles and stow top-level package folders into $HOME
if [ ! -d "$DOTFILES_DIR/.git" ]; then
  git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
else
  git -C "$DOTFILES_DIR" pull --ff-only
fi

for pkg_dir in "$DOTFILES_DIR"/*/; do
  [ -d "$pkg_dir" ] || continue
  pkg_name="$(basename "$pkg_dir")"
  case "$pkg_name" in
    .git | scripts | docs) continue ;;
  esac
  stow --restow -d "$DOTFILES_DIR" -t "$HOME" "$pkg_name"
done

