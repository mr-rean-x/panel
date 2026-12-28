#!/bin/bash
# DRAGON PANAL command menu (for MR AI / Atik)
set -e
cd "$HOME"
while true; do
  echo ""
  echo "===== DRAGON PANAL MENU ====="
  echo "1) Install DRAGON PANAL"
  echo "2) Start panel"
  echo "3) Stop panel"
  echo "4) Panel status / port check"
  echo "5) Tunnel status"
  echo "0) Exit"
  read -rp "Select: " c
  case "$c" in
    1)
      curl -fsSL https://raw.githubusercontent.com/mr-rean-x/panel/main/dragon-panal.zip.b64 -o dragon-panal.zip.b64
      base64 -d dragon-panal.zip.b64 > dragon-panal.zip
      rm -rf DRAGON-PANAL && unzip -o dragon-panal.zip
      cd DRAGON-PANAL && bash install.sh; cd "$HOME"
      ;;
    2) cd DRAGON-PANAL 2>/dev/null && (pm2 start ecosystem.config.cjs 2>/dev/null || nohup npm start > panel.log 2>&1 &); cd "$HOME"; echo "Started. Log: DRAGON-PANAL/panel.log" ;;
    3) pkill -f "node.*server" || true; echo "Stopped" ;;
    4) ss -tlnp | grep -E '6767|8080' || echo "Port 6767/8080 not listening"; curl -sI http://localhost:6767 | head -1 || true ;;
    5) ps aux | grep '[c]loudflared' || echo "cloudflared not running" ;;
    0) exit 0 ;;
    *) echo "Wrong option" ;;
  esac
done
