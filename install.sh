#!/usr/bin/env bash
# ==============================================================================
#  blue — one-click installer
#
#  Install  : curl -fsSL https://raw.githubusercontent.com/siddhantpashte123-hub/blue/main/install.sh | sudo bash
#  Uninstall: curl -fsSL https://raw.githubusercontent.com/siddhantpashte123-hub/blue/main/install.sh | sudo bash -s -- --uninstall
# ==============================================================================
set -euo pipefail

REPO="siddhantpashte123-hub/blue"
BRANCH="${BLUE_BRANCH:-main}"
BASE_URL="${BLUE_BASE_URL:-https://raw.githubusercontent.com/${REPO}/${BRANCH}}"
PREFIX="${BLUE_PREFIX:-/usr/local/bin}"
BIN="blue"
TARGET="${PREFIX}/${BIN}"
BFETCH="${PREFIX}/bluefetch"
TMP_DL=""

B=$'\e[1m'; D=$'\e[2m'; R=$'\e[0m'
BLUE=$'\e[38;5;39m'; GREEN=$'\e[32m'; RED=$'\e[31m'; YELLOW=$'\e[33m'

say()  { printf '%s\n' "$*"; }
ok()   { printf '%s✓%s %s\n' "$GREEN" "$R" "$*"; }
warn() { printf '%s!%s %s\n' "$YELLOW" "$R" "$*"; }
die()  { printf '%s✗%s %s\n' "$RED" "$R" "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

banner() {
  printf '%s' "$BLUE"
  cat <<'EOF'
  ██████╗ ██╗     ██╗   ██╗███████╗
  ██╔══██╗██║     ██║   ██║██╔════╝
  ██████╔╝██║     ██║   ██║█████╗
  ██╔══██╗██║     ██║   ██║██╔══╝
  ██████╔╝███████╗╚██████╔╝███████╗
  ╚═════╝ ╚══════╝ ╚═════╝ ╚══════╝
EOF
  printf '%s' "$R"
  printf '  %sblue installer%s %s— VPS toolkit%s\n\n' "$B$BLUE" "$R" "$D" "$R"
}

# ------------------------------------------------------------------- root ----
ensure_root() {
  [[ "${EUID:-$(id -u)}" -eq 0 ]] && return 0
  if ! have sudo; then
    die "Root/sudo chahiye. 'curl ... | sudo bash' se chalao."
  fi
  say "${D}root chahiye — sudo ke saath dobara chala rahe hain...${R}"
  local script="${BASH_SOURCE[0]:-}"
  if [[ -n "$script" && -f "$script" ]]; then
    exec sudo -E bash "$script" "$@"
  fi
  # piped install (curl | bash): script ko temp me le kar sudo se chalao
  local t
  t="$(mktemp)"
  if have curl; then
    curl -fsSL -m 60 -o "$t" "${BASE_URL}/install.sh" || die "install.sh download fail."
  elif have wget; then
    wget -qO "$t" "${BASE_URL}/install.sh" || die "install.sh download fail."
  else
    die "curl/wget nahi mila."
  fi
  exec sudo -E bash "$t" "$@"
}

# ------------------------------------------------------------------ fetch ----
fetch_blue() {
  local dest="$1"
  # 1) local file next to this script (offline / git clone install)
  local self_dir
  self_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo .)"
  if [[ -f "${self_dir}/${BIN}" ]]; then
    cp "${self_dir}/${BIN}" "$dest" && ok "Local copy use ki (${self_dir}/${BIN})"
    return 0
  fi
  # 2) download from repo
  local url="${BASE_URL}/${BIN}"
  say "${D}Download: ${url}${R}"
  if have curl; then
    curl -fsSL -m 120 -o "$dest" "$url"
  elif have wget; then
    wget -qO "$dest" "$url"
  else
    die "curl/wget dono nahi mile. Pehle 'apt install curl' karo."
  fi
  [[ -s "$dest" ]] || die "Downloaded file khaali hai."
  grep -q '^VERSION=' "$dest" || die "Downloaded file blue script nahi lagti."
}

# -------------------------------------------------------------- uninstall ----
uninstall() {
  if [[ -f "$TARGET" ]]; then
    rm -f "$TARGET"
    ok "Removed: $TARGET"
  else
    warn "$TARGET pehle se installed nahi tha."
  fi
  if [[ -f "$BFETCH" ]]; then
    rm -f "$BFETCH"
    ok "Removed: $BFETCH"
  fi
  rm -rf /root/blue-backups 2>/dev/null || true
  ok "blue uninstall ho gaya."
  exit 0
}

# ------------------------------------------------------------------ main -----
main() {
  banner

  for a in "$@"; do
    case "$a" in
      --uninstall|-u) ensure_root "$@"; uninstall ;;
      -h|--help)
        say "Usage: install.sh [--uninstall] [--prefix DIR]"
        say "Env  : BLUE_BRANCH, BLUE_BASE_URL, BLUE_PREFIX"
        exit 0 ;;
      --prefix=*) PREFIX="${a#*=}"; TARGET="${PREFIX}/${BIN}"
TMP_DL="" ;;
    esac
  done

  ensure_root "$@"

  say "1/4  Dependencies check"
  have curl || have wget || die "curl ya wget chahiye."
  have tar || warn "tar nahi hai (kaam chalega, backup feature ke liye install karo)."
  ok "ok"

  say "2/4  blue download"
  TMP_DL="$(mktemp)"
  trap '[[ -n "${TMP_DL:-}" ]] && rm -f "$TMP_DL"' EXIT
  fetch_blue "$TMP_DL"

  local ver
  ver="$(grep -m1 '^VERSION=' "$TMP_DL" | cut -d'"' -f2)"
  ok "version: ${ver:-unknown}"

  say "3/4  Install → $TARGET"
  mkdir -p "$PREFIX"
  install -m 0755 "$TMP_DL" "$TARGET"
  ok "installed blue"

  # bluefetch — standalone fetch command
  local self_dir bf_local
  self_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo .)"
  bf_local="${self_dir}/bluefetch"
  if [[ -x "$bf_local" ]]; then
    install -m 0755 "$bf_local" "$BFETCH"
  else
    cat > "$BFETCH" <<'WRAP'
#!/usr/bin/env bash
if command -v blue >/dev/null 2>&1; then exec blue fetch "$@"; fi
for p in /usr/local/bin/blue /usr/bin/blue "${HOME:-/root}/.local/bin/blue"; do
  [[ -x "$p" ]] && exec "$p" fetch "$@"
done
echo "bluefetch: 'blue' nahi mila. Pehle blue install karo." >&2
exit 1
WRAP
    chmod 0755 "$BFETCH"
  fi
  ok "installed bluefetch"

  say "4/4  Verify"
  if "$TARGET" version >/dev/null 2>&1; then
    ok "verified: $("$TARGET" version)"
  else
    die "Verify fail — $TARGET nahi chal raha."
  fi

  say ""
  say "${B}${GREEN}Ho gaya! 🎉${R}  ab terminal me try karo:"
  say ""
  say "    ${B}bluefetch${R}         ${D}# premium system panel${R}"
  say "    ${B}blue${R}              ${D}# interactive menu${R}"
  say "    ${B}blue update${R}       ${D}# apt update + upgrade${R}"
  say "    ${B}blue neofetch${R}     ${D}# neofetch install + run${R}"
  say "    ${B}blue doctor${R}       ${D}# health check${R}"
  say "    ${B}blue apps${R}         ${D}# bluekvm / vpsmanager installers${R}"
  say "    ${B}blue help${R}         ${D}# saare commands${R}"
  say ""
  say "${D}Uninstall: curl -fsSL ${BASE_URL}/install.sh | sudo bash -s -- --uninstall${R}"
  say ""
}

main "$@"
