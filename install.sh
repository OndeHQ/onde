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

# Resolve "latest" to actual tag via GitHub API
resolve_version() {
    local ver="$1"
    if [ "$ver" = "latest" ]; then
        local tag
        tag=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
            | grep '"tag_name"' \
            | sed -E 's/.*"([^"]+)".*/\1/')
        if [ -z "$tag" ]; then
            echo "Failed to resolve latest release tag" >&2
            exit 1
        fi
        echo "$tag"
    else
        echo "$ver"
    fi
}

PLATFORM="$(detect_platform)"
TAG="$(resolve_version "$VERSION")"
IS_WINDOWS=false
TMPFILE="/tmp/onde-install"

if [ "${PLATFORM%%-*}" = "windows" ]; then
    IS_WINDOWS=true
    FILENAME="onde-${TAG}-${PLATFORM}.zip"
    TMPFILE="/tmp/onde-install.zip"
else
    FILENAME="onde-${TAG}-${PLATFORM}.tar.gz"
    TMPFILE="/tmp/onde-install.tar.gz"
fi

DOWNLOAD_URL="${GITHUB}/releases/download/${TAG}/${FILENAME}"

mkdir -p "$INSTALL_DIR"

echo "Installing onde ${TAG} for ${PLATFORM}..."
echo "Downloading from ${DOWNLOAD_URL}"

if command -v curl &>/dev/null; then
    curl -fSL "$DOWNLOAD_URL" -o "$TMPFILE"
elif command -v wget &>/dev/null; then
    wget -q "$DOWNLOAD_URL" -O "$TMPFILE"
else
    echo "Error: curl or wget required" >&2
    exit 1
fi

echo "Extracting..."
if [ "$IS_WINDOWS" = true ]; then
    unzip -o "$TMPFILE" -d "$INSTALL_DIR" onde.exe 2>/dev/null || unzip -o "$TMPFILE" -d "$INSTALL_DIR"
else
    tar -xzf "$TMPFILE" -C "$INSTALL_DIR"
fi
rm -f "$TMPFILE"

BINARY="onde"
if [ "$IS_WINDOWS" = true ]; then
    BINARY="onde.exe"
fi

echo ""
echo "onde ${TAG} installed to ${INSTALL_DIR}/${BINARY}"
echo ""
echo "Add to your PATH:"
echo "  export PATH=\"${INSTALL_DIR}:\$PATH\""
echo ""
echo "Or add to your shell profile (~/.bashrc, ~/.zshrc):"
echo "  echo 'export PATH=\"${INSTALL_DIR}:\$PATH\"' >> ~/.bashrc"
echo ""
echo "Verify installation:"
echo "  onde --version"
