#!/data/data/com.termux/files/usr/bin/bash
# Installs Untis MCP:
#   curl -fsSL https://raw.githubusercontent.com/Alexius2408/untis-mcp/main/install.sh | bash
set -euo pipefail

NAME=untis-mcp
TITLE="Untis MCP"
REPO_NAME=untis-mcp
BINS=(untis-mcp)
PORT_MCP=8082 PORT_GATE=8083 PORT_TLS=18444
HOST=untis-mcp
TOKEN_KEY=WEBUNTIS_MCP_TOKEN

server_cmd() { printf '%s mcp --http 127.0.0.1:%s' "$BIN/untis-mcp" "$1"; }

# Option 2: newest code from the original project + our small token patch,
# built on the phone. Called before the normal install, replaces the binary.
build_from_upstream() {
	need_packages git golang
	local src=$TMPDIR/amcp-untis-src
	rm -rf "$src"
	step "Building from the original project (takes a few minutes)"
	git clone -q --depth 1 https://github.com/heiko-schabert/webuntis-cli "$src" || return 1
	fetch_file "$REPO" main patches/token.patch "$src/token.patch" || return 1
	(cd "$src" && git apply token.patch) || {
		warn "The token patch doesn't fit the newest code anymore."
		return 1
	}
	(cd "$src" && CGO_ENABLED=1 go build -trimpath -o "$BIN/untis-mcp.new" .) || return 1
	mv -f "$BIN/untis-mcp.new" "$BIN/untis-mcp"
	conf_set "$NAME" BUILD upstream
	ok "Built from the newest original code"
}

write_env_keys() {
	local f=$1 server school user secret
	if [ -f "$f" ]; then return; fi
	step "Your WebUntis login"
	say "Untis MCP logs in like the Untis Mobile app, with a key from your WebUntis profile."
	say "Your password is not needed and 2FA keeps working."
	say ""
	say "1. Open WebUntis in the browser and log in."
	say "2. Tap your name (profile) → ${B}Freigaben / Sharing${N} → ${B}Untis Mobile${N} → show the QR code / ${B}Display access data${N}."
	say "3. There you see Server, School, User and Key. Type them here:"
	ask server "Server (e.g. myschool.webuntis.com)" ""
	ask school "School" ""
	ask user "User" ""
	printf '%sKey (hidden):%s ' "$B" "$N"
	tty_read secret -s
	[ -n "$server" ] && [ -n "$school" ] && [ -n "$user" ] && [ -n "$secret" ] || die "Something is empty. Run the install again."
	write_env "$f" "WEBUNTIS_SERVER=$server" "WEBUNTIS_SCHOOL=$school" "WEBUNTIS_USERNAME=$user" \
		"WEBUNTIS_SECRET=$secret" "WEBUNTIS_MCP_TOKEN=$TOKEN" "WEBUNTIS_LOG_LEVEL=info"
	secret=
	if (set -a && . "$f" && "$BIN/untis-mcp" check-login) >/dev/null 2>&1; then
		ok "WebUntis login works"
	else
		warn "WebUntis login failed. Check the values in the settings app (Untis MCP → Settings) later."
	fi
}

_c=$(mktemp "${TMPDIR:-/data/data/com.termux/files/usr/tmp}/amcp-c.XXXXXX")
if [ -n "${AMCP_LOCAL_SRC:-}" ]; then
	cp "$AMCP_LOCAL_SRC/mcp-settings/scripts/connector.sh" "$_c"
elif [ -n "${AMCP_GH_TOKEN:-}" ]; then
	curl -fsSL -H "Authorization: Bearer $AMCP_GH_TOKEN" -H 'Accept: application/vnd.github.raw' \
		"https://api.github.com/repos/${AMCP_OWNER:-Alexius2408}/mcp-settings/contents/scripts/connector.sh?ref=main" -o "$_c"
else
	curl -fsSL "https://raw.githubusercontent.com/${AMCP_OWNER:-Alexius2408}/mcp-settings/main/scripts/connector.sh" -o "$_c"
fi
. "$_c"
rm -f "$_c"

# which code? asked before the install (not for updates)
if [[ " $* " != *" --update "* ]] && [ -z "${AMCP_NONINTERACTIVE:-}" ]; then
	load_lib
	step "Which version of the WebUntis part?"
	say "Untis MCP talks to WebUntis with webuntis-cli, a project by someone else."
	say "Pick which version of ${B}that part${N} you want (the rest of the setup is the same):"
	say ""
	say "  ${B}1${N}  Tested version (recommended) – the webuntis-cli version this was tested with."
	say "     Fast, known to work, but may miss newer changes."
	say "  ${B}2${N}  Newest webuntis-cli – downloaded and built on your phone (a few minutes)."
	say "     Might not work if webuntis-cli changed a lot. If it fails, you get version 1."
	ask UNTIS_CHOICE "1 or 2" "1"
	export UNTIS_CHOICE
fi
after_install() {
	if [ "${UNTIS_CHOICE:-1}" = 2 ]; then
		if build_from_upstream; then
			restart_service "$NAME$SFX" || warn "The self-built version doesn't start."
		else
			warn "Building failed – you keep the tested version (option 1)."
		fi
	fi
}
connector_main "$@"
