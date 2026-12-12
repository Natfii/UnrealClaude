#!/usr/bin/env bash
# Phase 9: Simple local check that the UnrealClaude plugin still builds.
# Usage:
#   ./Scripts/BuildPlugin.sh /path/to/UnrealEngine
# or set UE_ROOT first.
#
# Requires Unreal Engine 5.7 (or compatible) with the RunUAT script.

set -euo pipefail

UE_ROOT="${1:-${UE_ROOT:-}}"
if [[ -z "$UE_ROOT" ]]; then
  echo "ERROR: Pass the Unreal Engine root as the first argument or set UE_ROOT."
  echo "Example: ./Scripts/BuildPlugin.sh /opt/UnrealEngine"
  exit 1
fi

# Prefer the shell script. Never invoke .bat from bash.
UAT="$UE_ROOT/Engine/Build/BatchFiles/RunUAT.sh"
if [[ ! -f "$UAT" ]]; then
  # On Windows under Git Bash / MSYS, RunUAT.bat may be the only option;
  # still require the caller to be on a platform that can execute it.
  if [[ -f "$UE_ROOT/Engine/Build/BatchFiles/RunUAT.bat" ]]; then
    echo "ERROR: Found RunUAT.bat but this script is running under bash."
    echo "Run the Windows batch equivalent or install the Linux/Mac RunUAT.sh."
    exit 1
  fi
  echo "ERROR: Could not find RunUAT.sh at $UE_ROOT/Engine/Build/BatchFiles/"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_DIR="$(cd "$SCRIPT_DIR/../UnrealClaude" && pwd)"
PLUGIN_FILE="$PLUGIN_DIR/UnrealClaude.uplugin"
BRIDGE_DIR="$PLUGIN_DIR/Resources/mcp-bridge"

if [[ ! -f "$PLUGIN_FILE" ]]; then
  echo "ERROR: Plugin descriptor not found at $PLUGIN_FILE"
  exit 1
fi

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "ERROR: Node.js 18+ and npm are required to install MCP bridge dependencies."
  exit 1
fi

NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])')"
if (( NODE_MAJOR < 18 )); then
  echo "ERROR: Node.js 18 or newer is required (found $(node --version))."
  exit 1
fi

if [[ ! -f "$BRIDGE_DIR/package-lock.json" ]]; then
  echo "ERROR: MCP bridge package-lock.json not found at $BRIDGE_DIR"
  exit 1
fi

echo "Installing MCP bridge production dependencies..."
npm --prefix "$BRIDGE_DIR" ci --omit=dev

echo "Building UnrealClaude plugin..."
echo "  Engine : $UE_ROOT"
echo "  Plugin : $PLUGIN_FILE"

# -Rocket was deprecated; BuildPlugin no longer needs it.
"$UAT" BuildPlugin -Plugin="$PLUGIN_FILE" -Package="/tmp/UnrealClaude-Build"

echo "SUCCESS: Plugin build completed."
