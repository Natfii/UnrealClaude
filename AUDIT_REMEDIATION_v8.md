# Audit Remediation Summary (v8)

Applied against the static audit of `UnrealClaude-AllPhases-Audited-Fixed-v7.zip`.

## Release blockers fixed

1. **mcp-bridge submodule restored**
   - Cloned from `https://github.com/Natfii/ue5-mcp-bridge.git` into `UnrealClaude/Resources/mcp-bridge/`
   - `npm install --omit=dev` run so `node_modules` is present for distribution
   - Nested `.git` removed so the tree is a normal directory
   - Auth support added (see Security)

2. **Missing `ScriptExecutionTypes.h`**
   - `Private/Scripting/IScriptExecutor.h` was the only reference and was unused
   - Header and empty directory deleted

3. **Icon name**
   - `Resources/icon128.png` → `Resources/Icon128.png` (UE expects this casing on Linux/Mac)

4. **`CLAUDE.md.default`**
   - Confirmed not loaded by code; it is a user-facing template (documented in README)
   - Left in place as the default template users copy to project-root `CLAUDE.md`

## Build / link fixes

5. **`LevelEditor` module**
   - Added to `PublicDependencyModuleNames` in `UnrealClaude.Build.cs`
   - Required by `UnrealClaudeModule.cpp` and `MCPTool_CaptureViewport.cpp`

6. **`EditorScriptingUtilities` dependency**
   - `.uplugin` changed from `"Optional": true` to `"Optional": false` (module hard-depends on it)

7. **Unused / deprecated modules**
   - Removed `EditorStyle`, `Sockets`, and `Networking` from `Build.cs` (unused; code uses `FAppStyle`)

## Auth & security

8. **Case-insensitive Authorization header**
   - `IsAuthorized` now scans `Request.Headers` with `ESearchCase::IgnoreCase`
   - Fixes 401s when Node `fetch` sends lowercase `authorization`

9. **MCP config written via `FJsonObject`**
   - `ClaudeCodeRunner.cpp` no longer uses `FString::Printf` for the JSON document
   - Paths with quotes/backslashes cannot break the file

10. **Token cleanup on shutdown**
    - `FUnrealClaudeMCPServer::Stop()` deletes `Saved/UnrealClaude/mcp-config.json`
    - Session token is no longer left on disk after the editor exits

11. **Bridge auth integration**
    - `lib.js`: `authHeaders()`, all HTTP helpers accept optional `authToken`
    - `index.js`: reads `UNREAL_MCP_TOKEN`, passes token on every request
    - Token is never logged

12. **Status endpoint version**
    - Hard-coded `1.0.0` → `1.5.1` to match plugin `VersionName`

## CI / packaging / hygiene

13. **CI fails when UE is missing**
    - `.github/workflows/build-plugin.yml` now `exit 1` if `UE_ROOT` is unset/invalid
    - Documents requirement for a self-hosted runner with UE 5.7

14. **`BuildPlugin.sh`**
    - Removed deprecated `-Rocket` flag
    - No longer falls back to `RunUAT.bat` from bash (clear error instead)

15. **`FilterPlugin.ini`**
    - Stopped excluding `Resources/mcp-bridge/node_modules` so packaged builds include the bridge dependencies

16. **`.gitignore` (plugin-local)**
    - Removed `Binaries/` ignore so prebuilt editor modules can be kept for distribution

17. **`INSTALL_MAC.md`**
    - Replaced third-party fork URLs (`lateralsummer/UnrealClaudeMac`) with the main `Natfii/UnrealClaude` repo
    - Removed residual `-Rocket` from example commands

18. **Engine version check**
    - `#pragma message` → `static_assert(false, ...)` so unsupported engine majors/minors fail at compile time

## Still open / lower priority (not changed in this pass)

- Concurrent requests still share fixed filenames (`config`, `prompt.txt`, `system-prompt.txt`) — race risk under parallel Claude sessions
- Live Coding compile loop still sleeps on the game thread (up to 60s)
- Task worker still polls at 10 ms instead of waiting on its wake event
- Hidden-tool list still hard-coded in multiple places (C++ / README / bridge)
- No unit-test coverage for the new auth path
- Output byte-cap on the Claude process remains an open note from the original audit

Regenerate `AUDIT_REMEDIATION.diff` against the original v7 zip if a formal patch is required for the changelog.

## Remaining items completed (v8 continued)

19. **Unique per-request prompt files**
    - `prompt-<guid>.txt` / `system-prompt-<guid>.txt` under `Saved/UnrealClaude/requests/`
    - Files deleted after stdin is written (no fixed-name race)

20. **Hard byte cap on Claude process stdout**
    - `UnrealClaudeConstants::Process::MaxProcessOutputBytes` = 32 MiB
    - `ReadProcessOutput` truncates accumulation and stops growing NDJSON buffers

21. **Task worker no longer busy-polls**
    - `FMCPTaskQueue::Run` waits on `WakeUpEvent` (Submit/Stop trigger it) with cleanup-interval timeout

22. **Live Coding wait pumps game thread**
    - On game thread: 50 ms steps + `ProcessThreadUntilIdle`
    - Off game thread: 250 ms sleep
    - Still bounded to 60s; avoids a solid 0.5s×N freeze

23. **Hidden-tool single source of truth (C++)**
    - `UnrealClaudeConstants::HiddenTools::{IsHidden,IsBlockedFromTaskSubmit}`
    - `MCPTool_TaskSubmit` uses the constant
    - Bridge `HIDDEN_TOOL_NAMES` documents the required sync with C++

24. **CSPRNG token + constant-time compare**
    - Token from `FPlatformMisc::GetSecureRandomBytes` (GUID+cycles fallback)
    - `IsAuthorized` uses length-padded XOR-style constant-time compare

25. **Loopback note**
    - Documented that stock `FHttpServerModule` binds all interfaces; auth + CORS + session token are the controls

26. **Auth / policy unit tests**
    - `Private/Tests/MCPAuthTests.cpp` covers hidden-tool policy and output-cap constant
