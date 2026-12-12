# Phase 9 Changes - Basic Automated Build Check

Added a simple way to confirm the plugin still builds after changes. Existing source is not modified.

## What changed
- Added `Scripts/BuildPlugin.sh` — a small script that runs `RunUAT BuildPlugin` and fails clearly if the build fails.
- Added `.github/workflows/build-plugin.yml` — optional GitHub Action that runs the same check when a `UE_ROOT` repository variable is set.
- Documented how to run the check locally under the Contributing section of the README.

## Files added / modified
- Scripts/BuildPlugin.sh (new)
- .github/workflows/build-plugin.yml (new)
- README.md

## Verification notes
- The script is a pure addition; it does not change plugin behaviour.
- Local run requires a valid Unreal Engine 5.7 installation.
