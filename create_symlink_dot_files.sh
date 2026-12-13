
#!/usr/bin/env bash

set -e

# Get repository location
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Target configuration directory
CONFIG_DIR="$HOME/.config"

# Configuration directories
CONFIGS=(
    fastfetch
    fish
    ghostty
    helix
    kitty
    nvim
    zed
)

echo "Setting up dotfiles..."

mkdir -p "$CONFIG_DIR"

# Create directory symlinks
for config in "${CONFIGS[@]}"; do
    SOURCE="$DOTFILES_DIR/$config"
    TARGET="$CONFIG_DIR/$config"

    if [[ ! -d "$SOURCE" ]]; then
        echo "[ERROR] Source not found: $SOURCE"
        exit 1
    fi

    # Remove existing configuration
    if [[ -e "$TARGET" || -L "$TARGET" ]]; then
        rm -rf -- "$TARGET"
        echo "[REMOVE] $config"
    fi

    # Create symlink
    ln -s "$SOURCE" "$TARGET"
    echo "[LINK] $config"
done

# Handle Starship configuration
STARSHIP_SOURCE="$DOTFILES_DIR/starship.toml"
STARSHIP_TARGET="$CONFIG_DIR/starship.toml"

if [[ -e "$STARSHIP_TARGET" || -L "$STARSHIP_TARGET" ]]; then
    rm -f -- "$STARSHIP_TARGET"
    echo "[REMOVE] starship.toml"
fi

ln -s "$STARSHIP_SOURCE" "$STARSHIP_TARGET"
echo "[LINK] starship.toml"

echo "Dotfiles setup complete!"
