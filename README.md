# UnrealClaude

Bring Claude Code into the place where your Unreal projects take shape.

UnrealClaude is an Unreal Engine editor plugin that pairs a native chat panel
with an MCP server, so you can ask questions about your project and work with
its assets and editor tools without leaving the editor. This repository is a
community-maintained fork of [naftili/UnrealClaude](https://github.com/naftili/UnrealClaude).

> **Engine support:** Unreal Engine 5.7. The plugin descriptor currently targets
> UE 5.7; other engine versions have not been validated.

## What you can do

- Chat with Claude Code from the Unreal Editor and keep sessions between editor
  launches.
- Give Claude project context, including enabled plugins, modules, settings,
  recent assets, and your project instructions.
- Use MCP tools for editor tasks involving actors, levels, assets, Blueprints,
  Animation Blueprints, materials, Enhanced Input, and viewport capture.
- Keep script execution permission-gated, with project settings for trusted
  workflows.

UnrealClaude uses the Claude Code CLI and its existing sign-in. It does not
replace or include a Claude subscription.

## Requirements

- Unreal Engine 5.7
- Claude Code CLI installed and authenticated
- Node.js 18 or newer, with npm, for the MCP bridge
- A C++-capable Unreal Engine installation to build the plugin from source

The plugin descriptor lists Win64, Linux, and Mac as supported platforms.
Platform and editor-runtime testing is still needed before treating every
platform or workflow as production-ready.

## Build from source

Clone the repository and package the plugin with your Unreal Engine
installation:

```bash
git clone https://github.com/Apollo-dev-ops/Unreal-Claude-Mcp-.git
cd Unreal-Claude-Mcp-
./Scripts/BuildPlugin.sh /path/to/UnrealEngine-5.7
```

The build script installs the MCP bridge's locked production dependencies, then
writes the packaged plugin to `/tmp/UnrealClaude-Build`.
Copy that directory into your project's `Plugins/UnrealClaude` directory, then
open the project in Unreal Editor.

For platform-specific setup, see [Linux installation](INSTALL_LINUX.md) and
[macOS installation](INSTALL_MAC.md). The build script requires Unreal
Engine's `Engine/Build/BatchFiles/RunUAT.sh`, Node.js 18+, and npm.

Pull requests run the bridge tests on an isolated GitHub-hosted runner. The
full plugin build runs only after pushes to `main` or `master` and requires a
self-hosted Linux runner labeled `ue57`, with Unreal Engine 5.7 installed and
`UE_ROOT` configured.

## First launch

1. Start your Unreal project with the plugin enabled.
2. Open **Tools → Claude Assistant**.
3. Confirm Claude Code is available and signed in from your terminal with
   `claude`.
4. Start with a question about the open project, then use the available MCP
   tools as your workflow calls for them.

Script execution and console operations can affect project files or editor
state. Keep their permission controls enabled unless you intentionally trust
the workflow and environment.

The Unreal HTTP server currently listens on all interfaces and relies on its
session bearer token for access control. Firewall its port on shared or
multi-user machines, and do not expose it to untrusted networks.

## Project status

This fork is actively maintained, but it has not yet been built and exercised
inside a live Unreal Engine 5.7 editor in this environment. A successful source
review is not a substitute for validating editor startup, Claude
authentication, MCP connections, Blueprint operations, and platform-specific
behavior in a real project.

The plugin source is under `UnrealClaude/Source`; the MCP bridge source is
vendored under `UnrealClaude/Resources/mcp-bridge`.

To run the bridge tests:

```bash
cd UnrealClaude/Resources/mcp-bridge
npm ci
npm test
```

## License

See [`UnrealClaude/LICENSE`](UnrealClaude/LICENSE).
