# Phase 1 Changes - Claude CLI Path Discovery

Applied improvements to make finding the Claude CLI more reliable.

## What changed
- Added more common install locations (Homebrew, Yarn, pnpm, extra npm paths on Windows/Linux/macOS)
- Improved the `where`/`which` fallback so it checks every returned line and verifies the file exists
- Added clear logging of every path that was checked when the CLI cannot be found
- Updated user-facing error messages to include practical next steps (install + restart editor)

## Files modified
- UnrealClaude/Source/UnrealClaude/Private/ClaudeCodeRunner.cpp

## Verification notes
- Function signature of `GetClaudePath()` is unchanged
- Caching behavior is preserved
- Existing callers continue to work the same way
- No new dependencies or build system changes

## Next steps after this phase
Build the plugin and test both with and without the Claude CLI installed.
