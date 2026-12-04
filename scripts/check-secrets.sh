#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════╗
# ║  🛡️  Safety scanner: blocks secrets & personal info from GitHub   ║
# ╚══════════════════════════════════════════════════════════════════╝
#  Runs automatically before every commit (.githooks/pre-commit) and on
#  GitHub (.github/workflows/safety-check.yml). Run it by hand any time:
#
#      ./scripts/check-secrets.sh
#
#  Optional: list your own private words (your PIN, Wi-Fi name, street,
#  IP addresses, real entity names...) one per line in
#  .private-blocklist.txt. That file is git-ignored and never uploaded.

set -u
cd "$(dirname "$0")/.." || exit 2

RED=$'\033[31m'; GRN=$'\033[32m'; YLW=$'\033[33m'; BLD=$'\033[1m'; RST=$'\033[0m'
problems=0

# Every file that would be published (tracked + new, minus git-ignored)
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  FILES=$(git ls-files --cached --others --exclude-standard)
else
  FILES=$(find . -type f -not -path './.git/*' | sed 's|^\./||')
fi
# The scanner itself holds the patterns, so skip it
FILES=$(printf '%s\n' "$FILES" | grep -v -e '^scripts/check-secrets\.sh$' -e '^$' || true)

flag() { # title, grep output
  if [ -n "$2" ]; then
    printf '%s✗ %s%s\n' "$RED$BLD" "$1" "$RST"
    printf '%s\n' "$2" | cut -c1-200 | sed 's/^/    /'
    problems=$((problems + 1))
  else
    printf '%s✓%s %s\n' "$GRN" "$RST" "$1"
  fi
}

scan() { # extended regex, [extra grep flags]
  printf '%s\n' "$FILES" | while IFS= read -r f; do
    [ -f "$f" ] && grep -I -n -E ${2:-} -e "$1" "$f" 2>/dev/null | sed "s|^|$f:|"
  done
}

echo "${BLD}🛡️  Scanning $(printf '%s\n' "$FILES" | grep -c .) files for secrets and personal info...${RST}"
echo

# 1. Files that must never be published
flag "No secrets.yaml / HA database / private HA files" \
  "$(printf '%s\n' "$FILES" | grep -E -i '(^|/)(secrets\.yaml|known_devices\.yaml|ip_bans\.yaml|\.cloud|\.storage/|home-assistant_v2\.db|.*\.db$|\.env)' || true)"

# 2. Sensitive keys must use !secret (secrets.example.yaml holds placeholders only)
flag "Passwords / keys / tokens use !secret" \
  "$(scan '^[[:space:]]*-?[[:space:]]*(password|ssid|wifi_password|ota_password|api_password|key|token|access_token|api_key|client_secret|webhook_id|encryption_key|latitude|longitude|elevation)[[:space:]]*:[[:space:]]*[^[:space:]#]' -i \
     | grep -v -e '!secret' -e 'secrets\.example\.yaml:' \
     | grep -v -E ':[[:space:]]*"?(YOUR_|PASTE_|CHOOSE_)' || true)"

# 3. Placeholders in secrets.example.yaml must look like placeholders
flag "secrets.example.yaml has placeholders only" \
  "$(scan '^[a-z_]+:[[:space:]]*"?.+' \
     | grep 'secrets\.example\.yaml:' \
     | grep -v -E '"(YOUR_|PASTE_|CHOOSE_)|keypad_pin: "1369"' || true)"

# 4. IP addresses (skip 0.0.0.0 / 127.0.0.1)
flag "No IP addresses" \
  "$(scan '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' | grep -v -E '\b(0\.0\.0\.0|127\.0\.0\.1)\b' || true)"

# 5. MAC addresses + ESPHome auto-names that contain part of a MAC
flag "No MAC addresses / esphome-web-xxxxxx names" \
  "$(scan '([0-9A-Fa-f]{2}[:-]){5}[0-9A-Fa-f]{2}|esphome-web-[0-9a-f]{6}' || true)"

# 6. E-mail addresses
flag "No e-mail addresses" \
  "$(scan '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' | grep -v -E 'noreply@|@users\.noreply\.github\.com' || true)"

# 7. Tokens: JWT (HA long-lived tokens), GitHub, generic long keys
flag "No tokens or long keys" \
  "$( { scan 'eyJ[A-Za-z0-9_-]{10,}\.|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}'
        scan '[A-Za-z0-9+/]{40,}={0,2}' | grep -v -e 'https\?://' -e 'data:image/'; } | sort -u || true)"

# 8. Remote-access URLs that point at someone's house
flag "No remote-access URLs (Nabu Casa, DuckDNS, ...)" \
  "$(scan '[a-z0-9]+\.ui\.nabu\.casa|duckdns\.org|\.dyndns\.|webhook/[A-Za-z0-9_-]{10,}' -i || true)"

# 9. PINs typed straight into a lambda (pattern kept in a variable for macOS bash 3.2)
PIN_RE='(pin|code|passcode)[a-z_()]*[[:space:]]*==[[:space:]]*.?[0-9]{3,}'
flag "No hard-coded PIN codes" "$(scan "$PIN_RE" -i || true)"

# 10. Your personal blocklist
if [ -f .private-blocklist.txt ]; then
  hits=""
  while IFS= read -r word || [ -n "$word" ]; do
    word=$(printf '%s' "$word" | sed 's/[[:space:]]*$//')
    case "$word" in ''|'#'*) continue ;; esac
    h=$(printf '%s\n' "$FILES" | while IFS= read -r f; do
          [ -f "$f" ] && grep -I -n -i -F -e "$word" "$f" 2>/dev/null | sed "s|^|$f:|"
        done)
    [ -n "$h" ] && hits="$hits$h"$'\n'
  done < .private-blocklist.txt
  flag "None of your private words (.private-blocklist.txt)" "$(printf '%s' "$hits" | sed '/^$/d')"
else
  printf '%s–%s Personal blocklist not found (optional: create .private-blocklist.txt)\n' "$YLW" "$RST"
fi

echo
if [ "$problems" -gt 0 ]; then
  echo "${RED}${BLD}🚫 $problems check(s) failed. Fix the lines above before publishing.${RST}"
  exit 1
fi
echo "${GRN}${BLD}✅ All clear: nothing private found.${RST}"
