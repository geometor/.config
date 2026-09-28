#!/usr/bin/env bash
# Install / symlink org level configurations into workspace root

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Run deploy script
"$SCRIPT_DIR/deploy.sh" "$@"
