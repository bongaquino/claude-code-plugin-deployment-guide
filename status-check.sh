#!/usr/bin/env bash
# Standing health-check recipe for Claude Code plugins, marketplaces, and MCP servers.
# Run this before starting any new plugin/skill deployment to see what's already
# installed, enabled, or configured — avoids duplicate marketplace adds and
# catches plugins that just need enabling instead of reinstalling.

set -euo pipefail

echo "=== Installed plugins ==="
claude plugin list

echo
echo "=== Configured marketplaces ==="
claude plugin marketplace list

echo
echo "=== Configured MCP servers ==="
claude mcp list

echo
echo "=== Claude Code version ==="
claude --version
