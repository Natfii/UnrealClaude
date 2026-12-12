# Phase 5 Changes - Basic Blueprint Node Listing Support

The read-only ability to list and search nodes inside a Blueprint was already implemented in the `blueprint_query` tool. This phase confirmed the implementation and documented it.

## What already existed
- `blueprint_query` operations:
  - `get_nodes` — returns nodes with name, type/class, and graph
  - `search_nodes` — search by name/class substring
  - `get_node_pins`, `find_references`, etc.
- Parameter validation for Blueprint paths
- Tool description already lists the operations for Claude

## What this phase added
- Explicit mention in the README Features section so the capability is discoverable
- Confirmation that the operations are read-only and do not affect modify paths

## Files modified
- README.md

## Verification notes
- No code changes were required; existing query path remains unchanged.
- Modify operations are unaffected.
