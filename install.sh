#!/bin/bash
INSTALL_PATH="$HOME/.how-toolkit"
mkdir -p "$INSTALL_PATH"
cp bin/how.sh "$INSTALL_PATH/how.sh"

# Add to shell config
if [[ "$SHELL" == */zsh ]]; then
    CONF="$HOME/.zshrc"
else
    CONF="$HOME/.bashrc"
fi

if ! grep -q "how.sh" "$CONF"; then
    echo "source $INSTALL_PATH/how.sh" >> "$CONF"
    echo "Installation complete! Restart your terminal or run 'source $CONF'"
else
    echo "how-toolkit is already installed."
fi
