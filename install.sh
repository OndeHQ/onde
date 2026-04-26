#!/usr/bin/env bash
set -euo pipefail

REPO="OndeHQ/onde"
GITHUB="https://github.com/${REPO}"
INSTALL_DIR="${ONDE_HOME:-${HOME}/.onde/bin}"
VERSION="${1:-latest}"

# Detect OS and architecture
detect_platform() {
    local os arch
    os="$(uname -s | tr '[:upper:]' '[:lower:]')"
    arch="$(uname -m)"

    case "$os" in
        linux)   os="linux" ;;
        darwin)  os="macos" ;;
        mingw*|msys*|cygwin*) os="windows" ;;
        *) echo "Unsupported OS: $os" >&2; exit 1 ;;
    esac

    case "$arch" in
        x86_64|amd64)  arch="x86_64" ;;
        aarch64|arm64)  arch="aarch64" ;;
        *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
    esac

    echo "${os}-${arch}"
}

PLATFORM="$(detect_platform)"
FILENAME="onde-${VERSION}-${PLATFORM}.tar.gz"
DOWNLOAD_URL="${GITHUB}/releases/download/${VERSION}/${FILENAME}"

mkdir -p "$INSTALL_DIR"

echo "Installing onde ${VERSION} for ${PLATFORM}..."
echo "Downloading from ${DOWNLOAD_URL}"

if command -v curl &>/dev/null; then
    curl -fSL "$DOWNLOAD_URL" -o /tmp/onde.tar.gz
elif command -v wget &>/dev/null; then
    wget -q "$DOWNLOAD_URL" -O /tmp/onde.tar.gz
else
    echo "Error: curl or wget required" >&2
    exit 1
fi

echo "Extracting..."
tar -xzf /tmp/onde.tar.gz -C "$INSTALL_DIR"
rm -f /tmp/onde.tar.gz

echo ""
echo "onde installed to ${INSTALL_DIR}/onde"
echo ""
echo "Add to your PATH:"
echo "  export PATH=\"${INSTALL_DIR}:\$PATH\""
echo ""
echo "Or add to your shell profile (~/.bashrc, ~/.zshrc):"
echo "  echo 'export PATH=\"${INSTALL_DIR}:\$PATH\"' >> ~/.bashrc"
echo ""
echo "Verify installation:"
echo "  onde --version"
