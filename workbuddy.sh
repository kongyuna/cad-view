#!/bin/sh
# WorkBuddy can expose the connector in Settings while omitting it from a chat.
set -eu
PATH="$PATH:$HOME/.npm-global/bin:/usr/local/bin:/opt/homebrew/bin"
export PATH
for tool in node mcporter; do
  command -v "$tool" >/dev/null || { echo "缺少 $tool" >&2; exit 1; }
done
export MCPORTER_DAEMON_DIR="$HOME/.local/state/cad-view/wb"
export MCPORTER_KEEPALIVE=cad_view
export MCPORTER_DAEMON_TIMEOUT_MS=210000
run_mcporter() {
  mcporter --config "$HOME/.workbuddy/mcp.json" "$@"
}
case "${1:-}" in
  status|stop) run_mcporter daemon "$1" ;;
  drawing_task|inspect_context|search_evidence|render_evidence|prepare_drawing|trace_relations)
    [ "$#" = 2 ] || { echo '请提供工具名和一个 JSON 对象' >&2; exit 2; }
    node -e '
      const row = require(process.env.HOME + "/.workbuddy/mcp.json").mcpServers.cad_view
      if (!row || row.disabled) { console.error("cad_view 未启用"); process.exit(1) }
    '
    run_mcporter call "cad_view.$1" --timeout 210000 --output json --args "$2" ;;
  *) echo '请指定 cad_view 的公开工具名、status 或 stop' >&2; exit 2 ;;
esac
