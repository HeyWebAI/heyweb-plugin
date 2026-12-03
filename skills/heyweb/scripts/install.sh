#!/bin/sh
# Installs the heyweb program into ~/.heyweb/bin: the one version named in checksums.txt next to this file,
# downloaded from app.heyweb.ai and checked against the SHA-256 checksum written there. A download that does
# not match is deleted and nothing is installed. Nothing else on the computer is changed.
# For macOS, Linux, and Git Bash on Windows. Windows PowerShell: install.ps1.
set -eu

origin=https://app.heyweb.ai
here=$(cd "$(dirname "$0")" && pwd)

case "$(uname -s)" in
  Darwin) os=macos ;;
  Linux) os=linux ;;
  MINGW*|MSYS*|CYGWIN*) os=windows ;;
  *) echo "heyweb is not available for this system yet." >&2; exit 1 ;;
esac
case "$(uname -m)" in
  arm64|aarch64) arch=arm64 ;;
  x86_64|amd64) arch=x64 ;;
  *) echo "heyweb is not available for this kind of computer yet." >&2; exit 1 ;;
esac
file="heyweb-$os-$arch"
name=heyweb
# Windows has one build: the one for Intel and AMD computers also runs on Arm ones.
if [ "$os" = windows ]; then file=heyweb-windows-x64.exe; name=heyweb.exe; fi

# The line for this system: "<sha256>  v<version>/<file>".
line=$(awk -v file="$file" '$1 !~ /^#/ && $2 ~ ("^v[0-9][0-9.]*/" file "$") { print $1 " " $2 }' "$here/checksums.txt")
want=${line%% *}
path=${line#* }
if [ -z "$line" ]; then
  echo "This version of heyweb is not available for this computer yet ($os, $arch). Nothing was installed." >&2
  exit 1
fi
version=${path%%/*}
version=${version#v}

if command -v sha256sum >/dev/null 2>&1; then
  sum() { sha256sum "$1" | cut -d' ' -f1; }
elif command -v shasum >/dev/null 2>&1; then
  sum() { shasum -a 256 "$1" | cut -d' ' -f1; }
else
  echo "The download cannot be checked: this computer has neither sha256sum nor shasum. Nothing was installed." >&2
  exit 1
fi

dir="$HOME/.heyweb/bin"
if [ -f "$dir/$name" ] && [ "$(sum "$dir/$name")" = "$want" ]; then
  echo "heyweb $version is already installed: $dir/$name"
  exit 0
fi

mkdir -p "$dir"
new="$dir/heyweb.new"
if ! curl -fsSL "$origin/dl/$path" -o "$new" 2>/dev/null; then
  rm -f "$new"
  echo "heyweb $version could not be downloaded from $origin for this computer ($os, $arch). Check the internet connection; if it keeps failing, write to hello@heyweb.ai. Nothing was installed." >&2
  exit 1
fi
got=$(sum "$new")
if [ "$got" != "$want" ]; then
  rm -f "$new"
  echo "The download is not heyweb $version: its checksum is $got, expected $want. It was deleted and nothing was installed. Write to hello@heyweb.ai." >&2
  exit 1
fi
chmod +x "$new"
# Windows does not replace a program while it runs, but lets it be moved aside.
if [ "$os" = windows ] && [ -f "$dir/$name" ]; then
  rm -f "$dir/heyweb.old.exe" 2>/dev/null || true
  mv "$dir/$name" "$dir/heyweb.old.exe"
fi
mv "$new" "$dir/$name"
echo "heyweb $version is installed: $dir/$name (checksum matches)"
echo "Next: $dir/heyweb login"
