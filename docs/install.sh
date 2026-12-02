#!/bin/sh
# Install wend: downloads the latest build for this machine from
# github.com/adesinah/wend-releases, checks it against the published
# checksums, and puts it in ~/.local/bin (or $WEND_INSTALL_DIR).
#
#   curl -fsSL https://adesinah.github.io/wend-releases/install.sh | sh
#
# Set WEND_VERSION=v0.1.0 to install a given release instead of the latest.
set -eu

repo="adesinah/wend-releases"
dir="${WEND_INSTALL_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*"; }
fail() { printf 'wend install: %s\n' "$*" >&2; exit 1; }

case "$(uname -s)" in
  Darwin) os=darwin ;;
  Linux) os=linux ;;
  *) fail "this script supports macOS and Linux; on Windows, download the zip from https://github.com/$repo/releases/latest" ;;
esac
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  arm64 | aarch64) arch=arm64 ;;
  *) fail "unsupported processor: $(uname -m)" ;;
esac

if [ -n "${WEND_VERSION:-}" ]; then
  base="https://github.com/$repo/releases/download/$WEND_VERSION"
else
  base="https://github.com/$repo/releases/latest/download"
fi
base="${WEND_BASE_URL:-$base}" # for testing against a local build
file="wend_${os}_${arch}.tar.gz"

command -v curl >/dev/null 2>&1 || fail "curl is needed"
tmp="$(mktemp -d)"
trap 'code=$?; rm -rf "$tmp"; exit $code' EXIT

say "Downloading ${file}..."
curl -fsSL "$base/$file" -o "$tmp/$file" || fail "no build at $base/$file (is there a published release yet?)"
curl -fsSL "$base/checksums.txt" -o "$tmp/checksums.txt" || fail "could not download checksums.txt"

want="$(grep " $file\$" "$tmp/checksums.txt" | cut -d' ' -f1)"
[ -n "$want" ] || fail "$file is not listed in checksums.txt"
if command -v sha256sum >/dev/null 2>&1; then
  got="$(sha256sum "$tmp/$file" | cut -d' ' -f1)"
else
  got="$(shasum -a 256 "$tmp/$file" | cut -d' ' -f1)"
fi
[ "$want" = "$got" ] || fail "checksum mismatch for $file: expected $want, got $got"

tar -xzf "$tmp/$file" -C "$tmp" wend || fail "could not unpack $file"
mkdir -p "$dir"
install -m 0755 "$tmp/wend" "$dir/wend" 2>/dev/null || { cp "$tmp/wend" "$dir/wend" && chmod 0755 "$dir/wend"; }

say "Installed $("$dir/wend" version 2>/dev/null || echo wend) to $dir/wend"
case ":$PATH:" in
  *":$dir:"*) ;;
  *) say ""
     say "$dir is not on your PATH. Add this to your shell profile:"
     say "  export PATH=\"$dir:\$PATH\"" ;;
esac
say ""
say "Next: run 'wend doctor' inside a git repository to check your setup."
