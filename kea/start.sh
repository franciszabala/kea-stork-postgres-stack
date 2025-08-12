#!/usr/bin/env bash
set -euo pipefail

# Ensure the shared socket dir exists and has the exact perms CA expects.
# Group is _kea (created by packages). Use name (safer than hardcoding gid).
mkdir -p /var/run/kea
chown root:_kea /var/run/kea
chmod 0750 /var/run/kea

# Start Kea Control Agent (foreground)
# Uses /etc/kea/kea-ctrl-agent.conf which points to /var/run/kea/kea4-ctrl-socket
/usr/sbin/kea-ctrl-agent -c /etc/kea/kea-ctrl-agent.conf &
CTRL_PID=$!

# Start Stork Agent (env controls where the server is)
# Common env you can pass at runtime:
#   STORK_SERVER_URL=http://stork-server:8080
#   STORK_AGENT_HOSTNAME=<optional-friendly-name>
/usr/bin/stork-agent --use-env-file --env-file=/etc/stork/agent.env &
STORK_PID=$!

# Graceful shutdown
term() { kill -TERM "$CTRL_PID" "$STORK_PID" 2>/dev/null || true; wait "$CTRL_PID" "$STORK_PID" 2>/dev/null || true; }
trap term SIGINT SIGTERM

# Exit if either dies
wait -n "$CTRL_PID" "$STORK_PID"

# CMD ["/usr/sbin/kea-ctrl-agent", "-c", "/etc/kea/kea-ctrl-agent.conf"]
#"/usr/bin/stork-agent", "--use-env-file", "--env-file=/etc/stork/agent.env"