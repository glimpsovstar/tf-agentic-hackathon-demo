#!/usr/bin/env bash
# Installs tfpolicy and terraform-mcp-server from releases.hashicorp.com,
# verifying each zip against the published SHA256SUMS.
set -euo pipefail

TFPOLICY_VERSION="0.5.0"
MCP_VERSION="1.4.1"
BIN_DIR="/usr/local/bin"

arch="$(uname -m)"
case "$arch" in
  x86_64) arch="amd64" ;;
  aarch64|arm64) arch="arm64" ;;
  *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
esac

install_release() {
  local product="$1" version="$2"
  local zip="${product}_${version}_linux_${arch}.zip"
  local sums="${product}_${version}_SHA256SUMS"
  local tmp
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/$zip" "https://releases.hashicorp.com/${product}/${version}/${zip}"
  curl -fsSL -o "$tmp/$sums" "https://releases.hashicorp.com/${product}/${version}/${sums}"
  (cd "$tmp" && grep " ${zip}\$" "$sums" | sha256sum -c -)
  unzip -o -q "$tmp/$zip" "$product" -d "$tmp/out"
  sudo install -m 0755 "$tmp/out/$product" "$BIN_DIR/$product"
  echo "Installed $product $version"
}

install_release tfpolicy "$TFPOLICY_VERSION"
install_release terraform-mcp-server "$MCP_VERSION"

bash .foundations/scripts/bash/validate-env.sh || true
