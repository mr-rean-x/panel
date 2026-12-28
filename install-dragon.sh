#!/bin/bash
# DRAGON PANAL 1-click A-to-Z install (for MR AI)
# Usage: curl -fsSL https://raw.githubusercontent.com/mr-rean-x/panel/main/install-dragon.sh | bash
set -e
cd "$HOME"
echo "== DRAGON PANAL 1-click install =="
command -v curl >/dev/null || (apt-get update && apt-get install -y curl unzip)
command -v unzip >/dev/null || apt-get install -y unzip
curl -fsSL https://raw.githubusercontent.com/mr-rean-x/panel/main/dragon-panal.zip.b64 -o dragon-panal.zip.b64
base64 -d dragon-panal.zip.b64 > dragon-panal.zip
rm -rf DRAGON-PANAL
unzip -o dragon-panal.zip
cd DRAGON-PANAL
bash install.sh
echo "== Done. Panel: https://panel.mrreanpanal.dpdns.org =="
