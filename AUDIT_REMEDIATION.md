# UnrealClaude Audit Remediation

Date: 2026-11-19

This archive contains the source-level remediation pass performed against the uploaded UnrealClaude-AllPhases.zip.

## Fixed

1. Claude Code permission safety
   - Disabled `bSkipPermissions` by default.
   - Removed `Bash` from the default Claude tool allow-list.
   - Claude Code file writes remain behind Claude's normal permission flow.

2. MCP task queue lifecycle
   - Track detached background jobs with shared atomic state.
   - Wait for all background jobs before destroying the task queue or its tool registry.
   - Serialize the shutdown transition with task insertion so submissions racing shutdown cannot be stranded.
   - Reject new submissions after shutdown begins.
   - Mark pending tasks cancelled during shutdown so no pending task remains stranded after the worker exits.
   - Cancel pending game-thread ticker callbacks during shutdown.
   - Wake workers blocked on game-thread execution during shutdown.
   - Protect task result/timestamp state with a task-level critical section.

3. Task timeout/cancellation state
   - Timeout is treated as a terminal state and is not overwritten by later completion.
   - Cancellation state is synchronized with result writes.
   - Pending cancellation now records cancellation intent as well as terminal status.

4. Task execution dispatch
   - Queued tools now use one task-owned ticker dispatch path with the task timeout.
   - The task stores the ticker handle and completion event so shutdown can cancel the operation safely.

5. `task_submit`
   - Changed the annotation from read-only to modifying.
   - Rejects negative, zero, and excessively large timeouts.
   - Rejects hidden script-management tools through the task submission route.

6. Build dependency hygiene
   - Moved `DeveloperSettings` and `Json` to public module dependencies because public headers include their APIs.

7. HTTP error logging
   - Invalid JSON request bodies are no longer logged verbatim.
   - The log records payload size instead.

8. Tests
   - Added tests for the `task_submit` annotation.
   - Added a test preventing hidden tools from being routed through `task_submit`.
   - Added a test rejecting invalid timeout values.

## Not fully resolved in this pass

1. MCP HTTP authentication
   - The uploaded archive does not contain the `Resources/mcp-bridge` implementation declared by `.gitmodules`.
   - Adding a mandatory bearer token to the C++ HTTP server without updating the bridge would break the current integration contract.
   - Authentication therefore remains a release-blocking item until the bridge source is supplied and patched together with the plugin.

2. UE 5.7 compilation
   - No Unreal Engine 5.7 toolchain is available in this environment.
   - The modified C++ was checked structurally, but no real UE build was performed.

3. CI
   - The existing CI workflow still needs a real UE 5.7 self-hosted build runner.

4. Output-size limits
   - Claude process output and MCP response accumulation still need hard byte limits.

5. Large-file refactoring
   - The project still contains files above the documented 500-line limit.

## Recommended validation order

1. Build the plugin against the target UE 5.7 installation.
2. Run the full editor automation test suite.
3. Exercise task submission, timeout, cancellation, shutdown, and editor restart.
4. Supply the MCP bridge source and patch HTTP authentication as one integration change.
5. Run the bridge test suite.
6. Perform a second security review after the bridge changes.

## Second remediation pass

Additional source-level hardening applied:

- Screenshot image-path containment now checks normalized directory boundaries rather than a raw string prefix, preventing sibling-prefix paths such as `screenshots_evil` from passing the check.
- Async task progress no longer reports 100% for failed, cancelled, or timed-out tasks.
- Timeout handling wakes a worker waiting for game-thread execution after a timeout is recorded.

## Not completed in this environment

- MCP HTTP authentication requires coordination with the missing `Resources/mcp-bridge` source. The archive contains `mcp-config.json` and documentation, but no bridge implementation.
- UE 5.7 compilation and runtime validation require an Unreal Engine 5.7 environment.
- Full integration testing of the MCP bridge requires the bridge source and its runtime dependencies.


## MCP HTTP authentication hardening

The built-in MCP HTTP server now requires `Authorization: Bearer <session-token>` on every MCP route. A fresh session token is generated when the server instance is created. The token is injected only into the runtime Claude MCP configuration through `UNREAL_MCP_TOKEN`.

The upstream `Natfii/ue5-mcp-bridge` submodule is not included in the supplied archive. `Resources/mcp-bridge-auth.patch` documents the bridge-side change required to forward the token on every HTTP request.

The token is intentionally not stored in source control, plugin settings, or static `.mcp.json`.
