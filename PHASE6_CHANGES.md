# Phase 6 Changes - Improve Project Context Token Usage Further

Made the default context injected into normal chat prompts even smaller while keeping the full context available on demand.

## What changed
- Default one-line summary in `GetContextSummary()` is now more compact (omits total asset count).
- Caps used by the on-demand full context (`FormatContextForPrompt`) were reduced:
  - MaxClassesToFormat: 30 → 20
  - MaxDirectoriesToShow: 10 → 6
  - MaxAssetTypesToShow: 15 → 8
- Comments in `ClaudeSubsystem` and constants updated to match the new defaults.
- README Project Context section now states that the chat uses a compact summary and full context is available via `unreal_get_project_context`.

## Files modified
- UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeConstants.h
- UnrealClaude/Source/UnrealClaude/Private/ProjectContext.cpp
- UnrealClaude/Source/UnrealClaude/Private/ClaudeSubsystem.cpp
- README.md

## Verification notes
- Normal chat still receives a useful project identifier + counts.
- Full context path (`/mcp/project_context` and `unreal_get_project_context`) continues to work, just with tighter default limits.
- No change to context gathering logic itself.
