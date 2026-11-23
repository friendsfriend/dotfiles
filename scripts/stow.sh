#!/usr/bin/env bash
set -e

stow_folder() {
  local target="$1"
  local source="$2"

  # Check if both parameters are provided
  if [[ -z "$target" || -z "$source" ]]; then
    echo "Usage: stow_with_target_check <target> <source>"
    return 1
  fi

  # Create the target directory if it doesn't exist
  if [[ ! -d "$target" ]]; then
    echo "Target directory '$target' does not exist. Creating it..."
    mkdir -p "$target"
  fi

  # Run the stow command
  echo "Creating symlink for $3 from $source to $target"

  stow -t "$target" "$source"
}

link_btop_theme() {
  local target="$HOME/.config/btop/themes/current.theme"
  local source="$HOME/.config/btop/themes/catppuccin_mocha.theme"

  if [[ "$DOTFILES_ENV" == "omarchy" ]]; then
    source="$HOME/.local/state/omarchy/current/theme/btop.theme"
  fi

  ln -sfn "$source" "$target"
}

# Preserve a local init.lua on machines where Rex already created one, then
# replace it with the repository-managed config.
stow_rex_config() {
  local target_dir="$HOME/.config/rex"
  local target="$target_dir/init.lua"

  mkdir -p "$target_dir"

  if [[ -e "$target" && ! -L "$target" ]]; then
    local backup="$target.backup.$(date +%Y%m%d-%H%M%S)"
    echo "Backing up existing Rex config to $backup"
    mv "$target" "$backup"
  fi

  stow_folder "$target_dir" rex
}

# Stow links the folders in the repository to the specified config locations so that the system finds them

cd ~/dotfiles || exit
case "$DOTFILES_ENV" in
minimal)
  stow_folder "$HOME"/.config/fastfetch/ fastfetch
  stow_folder "$HOME"/ zsh
  stow_folder "$HOME"/.config/nvim/ nvim
  stow_folder "$HOME"/.config/ghostty/ ghostty
  stow_rex_config
  stow_folder "$HOME"/.config/herdr/ herdr
  stow_folder "$HOME"/.config/sketchybar/ sketchybar
  ln -sf ~/dotfiles/sketchybar/minimal/sketchybarrc "$HOME"/.config/sketchybar/sketchybarrc
  mkdir -p "$HOME"/.config/aerospace
  ln -sf ~/dotfiles/aerospace/minimal/aerospace.toml "$HOME"/.config/aerospace/aerospace.toml
  stow_folder "$HOME"/.config/starship starship
  stow_folder "$HOME"/ tmux
  stow_folder "$HOME"/.config/sesh/ sesh
  stow_folder "$HOME"/.config/btop/ btop
  stow_folder "$HOME"/.config/hunk/ hunk
  ;;
work)
  stow_folder "$HOME"/.config/fastfetch/ fastfetch
  stow_folder "$HOME"/.config/btop/ btop
  stow_folder "$HOME"/ zsh
  stow_folder "$HOME"/.config/nvim/ nvim
  stow_folder "$HOME"/.config/ghostty/ ghostty
  stow_rex_config
  stow_folder "$HOME"/.config/herdr/ herdr
  stow_folder "$HOME"/.config/sketchybar/ sketchybar
  ln -sf ~/dotfiles/sketchybar/work/sketchybarrc "$HOME"/.config/sketchybar/sketchybarrc
  mkdir -p "$HOME"/.config/aerospace
  ln -sf ~/dotfiles/aerospace/work/aerospace.toml "$HOME"/.config/aerospace/aerospace.toml
  stow_folder "$HOME"/.config/starship starship
  stow_folder "$HOME"/ tmux
  stow_folder "$HOME"/.config/sesh/ sesh
  cd ~/dotfiles/ideavim || exit
  stow_folder "$HOME"/ ideavimrc
  stow_folder "$HOME"/ ataman
  cd ~/dotfiles || exit
  stow_folder "$HOME"/.config/hunk/ hunk
  ;;
omarchy)
  stow_folder "$HOME"/.config/fastfetch/ fastfetch
  stow_folder "$HOME"/ zsh
  stow_folder "$HOME"/.config/nvim/ nvim
  stow_folder "$HOME"/.config/ghostty/ ghostty
  # omarchy uses Alt chords instead of the macOS cmd/super passthroughs
  ln -sf ~/dotfiles/ghostty/keybinds-omarchy "$HOME"/.config/ghostty/keybinds
  stow_folder "$HOME"/.config/herdr/ herdr
  ln -sf ~/dotfiles/herdr/config-omarchy.toml "$HOME"/.config/herdr/config.toml
  stow_folder "$HOME"/.config/starship starship
  stow_folder "$HOME"/ tmux
  stow_folder "$HOME"/.config/sesh/ sesh
  stow_folder "$HOME"/.config/hunk/ hunk
  hyprctl reload
  ;;
*)
  echo "Invalid DOTFILES_ENV value. Please set it to 'minimal', 'work' or 'omarchy'."
  exit 1
  ;;
esac

link_btop_theme
cd ~/dotfiles/scripts || exit
