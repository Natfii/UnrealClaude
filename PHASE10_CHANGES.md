# Phase 10 Changes - Prepare for Wider Engine Version Support (Preparation Only)

Preparation only. No functional changes. The plugin continues to target and behave exactly as before on Unreal Engine 5.7.

## What changed
- Added central version macros `UNREALCLAUDE_ENGINE_VERSION_MAJOR` / `MINOR` (currently 5 / 7) in `UnrealClaudeConstants.h`, with a soft `#pragma message` if the engine version differs.
- Updated the `.uplugin` description to state that current support is 5.7 only.
- Updated the README to clearly state 5.7 support and list the main areas that would need work for 5.5 or 5.8 (AnimGraph, HTTP/editor modules, Enhanced Input / Live Coding, Slate / Asset Registry).
- Added a short comment in the module startup path pointing to the version macros.

## Files modified
- UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeConstants.h
- UnrealClaude/UnrealClaude.uplugin
- UnrealClaude/Source/UnrealClaude/Private/UnrealClaudeModule.cpp
- README.md

## Verification notes
- EngineVersion in the .uplugin remains "5.7.0".
- No API calls were changed.
- Behaviour on 5.7 is identical.
