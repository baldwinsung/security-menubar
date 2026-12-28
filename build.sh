#!/bin/bash
# build.sh — build SecurityMenuBar from source and install to /Applications.
# Needs the Xcode command line tools (xcode-select --install).
set -euo pipefail
cd "$(dirname "$0")"
./bundle.sh
ditto -c -k --keepParent dist/SecurityMenuBar.app dist/SecurityMenuBar.zip
shasum -a 256 dist/SecurityMenuBar.zip > dist/SecurityMenuBar.zip.sha256
./install.sh --zip dist/SecurityMenuBar.zip --sha256 dist/SecurityMenuBar.zip.sha256
