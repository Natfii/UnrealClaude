# Phase 4 Changes - Tighten Security Around Console and Script Tools

Made the existing security rules more explicit and consistent. No new execution paths were added.

## What changed
- Strengthened the comment block in `MCPParamValidator` explaining why `py`/`python`, `keybind`, and `setbind` are blocked (they are rejected before the permission dialog or auto-approve path).
- Confirmed `run_console_command` always goes through the denylist then the shared `FScriptExecutionManager` permission path (same as other scripts).
- Added unit tests that verify `py`, `python`, `keybind`, and `setbind` are rejected.
- Updated the README security note so it explicitly mentions the denylist items and that they stay blocked even when auto-approve is on.
- The hidden-tools list (`execute_script`, `run_console_command`, `cleanup_scripts`, `get_script_history`) is still documented in the README and must stay in sync with `HIDDEN_TOOL_NAMES` in the MCP bridge submodule.

## Files modified
- UnrealClaude/Source/UnrealClaude/Private/MCP/MCPParamValidator.cpp
- UnrealClaude/Source/UnrealClaude/Private/Tests/MCPParamValidatorTests.cpp
- README.md

## Verification notes
- Denylist check happens before any permission dialog or auto-approve logic.
- Existing allowed console commands (e.g. `stat fps`) remain allowed by the validator.
- No functional change to the success path for approved commands.

## Audit fix
- During final audit the new denylist tests were found inside the wrong test case ("accepts 'stat fps'").
- Moved them into their own `Describe("blocks interpreter escapes")` block so the test structure is correct.
