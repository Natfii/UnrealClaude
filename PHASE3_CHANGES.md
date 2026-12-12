# Phase 3 Changes - Better Diagnostics When Claude Process Fails to Start

Improved logging and user-facing messages when the Claude CLI process fails to start or exits with an error. Successful streaming behaviour is unchanged.

## What changed
- LaunchProcess now logs the full command line, working directory, and a short list of common causes when CreateProc fails (no exit code exists in this case).
- The chat/notification message on start failure includes the path, working directory, a truncated command, and practical next steps, and points the user to the Output Log for the full command.
- When the process exits with a non-zero code (or is otherwise marked failed), the exit code and any captured output (truncated) are written to the log.
- If the process fails and produces no parsed response, the user receives a short diagnostic message instead of a blank one.
- Existing timeout, pipe cleanup, and thread cleanup paths are untouched.

## Files modified
- UnrealClaude/Source/UnrealClaude/Private/ClaudeCodeRunner.cpp

## Verification notes
- Success path (exit code 0, valid NDJSON) still calls ReportCompletion with the parsed text.
- Pipe and process handle cleanup still happens in all paths.
- No new dependencies or API changes.
