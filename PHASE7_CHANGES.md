# Phase 7 Changes - Simple Settings Page in the Editor

Exposed and polished the existing settings so the main options are easy to find and understand.

## What changed
- Confirmed `UUnrealClaudeSettings` is registered under Project Settings → Plugins → Unreal Claude (via UDeveloperSettings).
- Grouped settings into clear categories:
  - Server — MCP Server Port
  - Security — Auto-approve script execution
- Added / improved tooltips that match the code comments.
- Added a section description that notes the plugin works with defaults even if the page is never opened.
- README Configuration section updated to mention the UI location and that opening the page is optional.

## Files modified
- UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeSettings.h
- README.md

## Verification notes
- Changing a setting still requires an editor restart to take effect (same as before).
- Plugin load path does not depend on the settings page being opened.
- No new behaviour was added; only existing settings are exposed.
