#!/usr/bin/env sh
set -eu

REPO="${REPO:-leenattress/gratuitous}"
VERSION="${VERSION:-latest}"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
BIN_NAME="gratuitous"

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

resolve_asset_name() {
  uname_out="$(uname -s)"

  case "$uname_out" in
    Darwin)
      echo "gratuitous-macos-latest.tar.gz"
      return 0
      ;;
    Linux)
      distro_id=""
      if [ -f /etc/os-release ]; then
        distro_id="$(. /etc/os-release && echo "${ID:-}")"
      fi

      case "$distro_id" in
        arch|manjaro)
          echo "gratuitous-archlinux.tar.gz"
          ;;
        *)
          echo "gratuitous-ubuntu-latest.tar.gz"
          ;;
      esac
      return 0
      ;;
    *)
      echo "Unsupported OS: $uname_out" >&2
      exit 1
      ;;
  esac
}

build_download_url() {
  asset="$1"
  if [ "$VERSION" = "latest" ]; then
    echo "https://github.com/$REPO/releases/latest/download/$asset"
  else
    echo "https://github.com/$REPO/releases/download/$VERSION/$asset"
  fi
}

main() {
  require_cmd curl
  require_cmd tar
  require_cmd install

  asset="$(resolve_asset_name)"
  url="$(build_download_url "$asset")"

  tmp_dir="$(mktemp -d)"
  archive="$tmp_dir/$asset"
  extract_dir="$tmp_dir/extracted"
  mkdir -p "$extract_dir"

  cleanup() {
    rm -rf "$tmp_dir"
  }
  trap cleanup EXIT

  echo "Downloading: $url"
  curl -fL "$url" -o "$archive"

  tar -xzf "$archive" -C "$extract_dir"

  binary_path="$extract_dir/$BIN_NAME"
  if [ ! -f "$binary_path" ]; then
    echo "Downloaded archive did not contain $BIN_NAME" >&2
    exit 1
  fi

  mkdir -p "$INSTALL_DIR"
  install -m 0755 "$binary_path" "$INSTALL_DIR/$BIN_NAME"

  echo "Installed $BIN_NAME to $INSTALL_DIR/$BIN_NAME"
  echo "If needed, add this to PATH: export PATH=\"$INSTALL_DIR:\$PATH\""
}

main "$@"
