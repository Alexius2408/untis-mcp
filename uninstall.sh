#!/data/data/com.termux/files/usr/bin/bash
# Removes Untis MCP:
#   curl -fsSL https://raw.githubusercontent.com/Alexius2408/untis-mcp/main/uninstall.sh | bash
set -euo pipefail

NAME=untis-mcp
TITLE="Untis MCP"
BINS=(untis-mcp)
CONNECTOR_ID=untis

extra_cleanup() {
	rm -rf "$TMPDIR/amcp-untis-src"
	# option 2 built webuntis-cli on the phone with Go, which keeps a cache
	if [ "$(conf_get "$NAME" BUILD)" = upstream ] && { [ -d "$HOME/go" ] || [ -d "$HOME/.cache/go-build" ]; }; then
		if yes_no "Remove Go's download and build cache (~/go, ~/.cache/go-build)? Say no if you use Go yourself." N; then
			remove_paths "$HOME/go" "$HOME/.cache/go-build"
		fi
	fi
}

_t=$(mktemp -d "${TMPDIR:-/data/data/com.termux/files/usr/tmp}/amcp-un.XXXXXX")
for _f in scripts/lib.sh scripts/uninstall.sh; do
	if [ -n "${AMCP_LOCAL_SRC:-}" ]; then
		cp "$AMCP_LOCAL_SRC/mcp-settings/$_f" "$_t/${_f#scripts/}"
	elif [ -n "${AMCP_GH_TOKEN:-}" ]; then
		curl -fsSL -H "Authorization: Bearer $AMCP_GH_TOKEN" -H 'Accept: application/vnd.github.raw' \
			"https://api.github.com/repos/${AMCP_OWNER:-Alexius2408}/mcp-settings/contents/$_f?ref=main" -o "$_t/${_f#scripts/}"
	else
		curl -fsSL "https://raw.githubusercontent.com/${AMCP_OWNER:-Alexius2408}/mcp-settings/main/$_f" -o "$_t/${_f#scripts/}"
	fi
done
. "$_t/lib.sh"
. "$_t/uninstall.sh"
rm -rf "$_t"

connector_uninstall "$@"
