# Phase 2 Changes - Custom MCP Server Port

Added an optional setting so the MCP HTTP server port is no longer hard-coded to 3000.

## What changed
- Added `MCPServerPort` (int32, default 3000) to `UUnrealClaudeSettings` under the Server category
- `FUnrealClaudeModule::GetMCPServerPort()` now reads the setting, clamps to 1024–65535, and falls back to the constant if the value is invalid
- MCP server start already used `GetMCPServerPort()`, so it automatically picks up the setting
- MCP config file written for Claude Code now uses the same live port
- Editor MCP status message shows the actual listening port and mentions the correct port in troubleshooting text
- README Configuration and Troubleshooting sections updated

## Files modified
- UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeSettings.h
- UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeModule.h
- UnrealClaude/Source/UnrealClaude/Private/UnrealClaudeModule.cpp
- UnrealClaude/Source/UnrealClaude/Private/ClaudeCodeRunner.cpp
- UnrealClaude/Source/UnrealClaude/Private/ClaudeEditorWidget.cpp
- README.md

## Behaviour
- Default remains 3000 when the setting is left alone
- Changing the setting requires an editor restart
- Out-of-range values are logged and fall back to 3000

## Next steps after this phase
Build the plugin and confirm:
1. Server starts on 3000 when the setting is unchanged
2. Changing the setting and restarting the editor makes the server (and MCP config) use the new port
3. Status message and logs show the actual port
