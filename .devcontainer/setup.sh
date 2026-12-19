#!/usr/bin/env bash
# .devcontainer/setup.sh
set -e # Exit immediately if any command fails

sudo chsh -s /bin/bash $(whoami)

echo "=== Running postCreate Setup ==="

# Git identity. The container has no ~/.gitconfig of its own and the host's is not mounted, so
# without this every commit fails on "unable to auto-detect email address". Ahead of the installs
# below so a surprise here does not leave a half-built toolchain.
echo "Configuring Git identity ..."
git config --global user.name "pvillela"
git config --global user.email "pvillela@gmail.com"

# Local binary folder
export LOCAL_BIN="$HOME/.local/bin"
mkdir -p ${LOCAL_BIN}

# echo "Installing Rust ..."
# curl --proto '=https' --tlsv1.2 -sSfL https://sh.rustup.rs | bash

echo "Installing Claude Code..."

# Download and execute the official native installer (requires no sudo or Node at runtime)
curl -fsSL https://claude.ai/install.sh | bash

# Ensure ~/.local/bin is explicitly added to the PATH for non-interactive shells if needed
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
fi

echo "Claude Code installation complete!"

# echo "Installing Bun ..."
# curl -fsSL https://bun.com/install | bash
# export BUN_INSTALL="$HOME/.bun"
# export PATH="$BUN_INSTALL/bin:$PATH"

echo "Installing oh-my-pi ..."
# bun install -g @oh-my-pi/pi-coding-agent
curl -fsSL https://omp.sh/install | sh

# echo "Installing Gemini CLI ..."
# (source ${NVM_DIR}/nvm.sh && npm install -g @google/gemini-cli)

echo "Installing herdr ..."
curl -fsSL https://herdr.dev/install.sh | sh

echo "Installing Zellij ..."
ZELLIJ_VERSION=0.44.3
curl -LO https://github.com/zellij-org/zellij/releases/download/v${ZELLIJ_VERSION}/zellij-x86_64-unknown-linux-musl.tar.gz && \
    tar -xvzf zellij-x86_64-unknown-linux-musl.tar.gz && \
    chmod +x zellij
mv zellij ${LOCAL_BIN}/ && \
    rm zellij-x86_64-unknown-linux-musl.tar.gz

# mdBook, to preview the book locally with `mdbook serve`. Keep the version and checksum the same as
# in .github/workflows/pages.yml, so that the preview matches the published site.
echo "Installing mdBook ..."
MDBOOK_VERSION=0.5.4
MDBOOK_SHA256=5222beabd3e37dc5be0d18ff99b79058469354db5c220153a1b92db5ba12be89
curl -sSfL -o /tmp/mdbook.tar.gz https://github.com/rust-lang/mdBook/releases/download/v${MDBOOK_VERSION}/mdbook-v${MDBOOK_VERSION}-x86_64-unknown-linux-musl.tar.gz
echo "${MDBOOK_SHA256}  /tmp/mdbook.tar.gz" | sha256sum -c
tar -xzf /tmp/mdbook.tar.gz -C "${LOCAL_BIN}" mdbook
rm /tmp/mdbook.tar.gz

# Lean is not installed here: it is the host's elan, bind-mounted at ELAN_HOME (devcontainer.json).
# ~/.bashrc is how it reaches every PATH: shells read it, and VS Code and `devcontainer exec` take
# their environment from a login shell.
export PATH="$ELAN_HOME/bin:$PATH"
echo "export PATH=\"\$ELAN_HOME/bin:\$PATH\"" >> "$HOME/.bashrc"
if ! command -v elan >/dev/null; then
    echo "!!! elan not found in $ELAN_HOME: install it on the host, then rebuild the container"
fi

# Add local binary folder to PATH
echo "export PATH=\"\$LOCAL_BIN:\$PATH\"" >> "$HOME/.bashrc"

echo "=== Setup complete ==="