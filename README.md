Fork and Maintenance Status

UnrealClaude is a fork of the original "Natfii/UnrealClaude" (https://github.com/Natfii/UnrealClaude) project.

This repository contains ongoing maintenance, auditing, remediation, and development work performed in this fork.

The current v8 remediation pass focused on improving the existing Unreal Engine 5.7 plugin across:

- MCP bridge integration
- Unreal Engine module dependencies
- Authentication
- MCP configuration
- Token handling
- Task execution
- Live Coding handling
- Build scripts
- CI configuration
- Plugin metadata
- Security controls
- Documentation

The current version has not yet been tested in a live Unreal Engine 5.7 environment. Runtime validation, platform testing, MCP testing, Blueprint testing, and Live Coding testing remain outstanding.

Upstream project:

https://github.com/Natfii/UnrealClaude


UnrealClaude

"Unreal Engine" (https://img.shields.io/badge/Unreal%20Engine-5.7-313131?style=flat&logo=unrealengine&logoColor=white)
"C++" (https://img.shields.io/badge/C%2B%2B-20-00599C?style=flat&logo=c%2B%2B&logoColor=white)
"Platform" (https://img.shields.io/badge/Platform-Win64%20%7C%20Linux%20%7C%20Mac-0078D6?style=flat&logo=windows&logoColor=white)
"Claude Code" (https://img.shields.io/badge/Claude%20Code-Integration-D97757?style=flat&logo=anthropic&logoColor=white)
"MCP" (https://img.shields.io/badge/MCP-20%2B%20Tools-8A2BE2?style=flat)
"License" (https://img.shields.io/badge/License-MIT-green?style=flat)

Claude Code CLI integration for Unreal Engine 5.7. UnrealClaude provides AI-assisted Unreal Engine development directly inside the editor through a native chat interface and MCP server.

«Status: Audited and remediated through Phase 10 / v8.

Important: The current version has NOT yet been tested in a live Unreal Engine 5.7 environment. The fixes and additions described below are based on source-level auditing, code remediation, configuration review, and build/configuration preparation. Runtime validation is still required.»

«Supported Platforms: Windows (Win64), Linux, and macOS (Apple Silicon).»

«Engine support: Unreal Engine 5.7 only. The plugin descriptor is locked to 5.7.0.»

---

Project Status

Current state

The project has gone through a substantial audit and remediation pass.

The v8 remediation addressed issues across the Unreal plugin, MCP bridge integration, build system, authentication, configuration handling, task execution, security controls, and documentation.

The repository is now prepared for the next stage: building and testing the plugin against a real Unreal Engine 5.7 installation.

Validation status

Area| Status
Source audit| Complete
v8 remediation| Complete
MCP bridge integration review| Complete
Plugin configuration review| Complete
Build script review| Complete
CI configuration| Updated
Security-related code review| Updated
Unreal Engine 5.7 runtime testing| Not yet performed
Full plugin build against UE 5.7| Pending
MCP runtime testing| Pending
Blueprint tool testing| Pending
Live Coding testing| Pending
Windows testing| Pending
Linux testing| Pending
macOS testing| Pending

Do not consider the current release production-validated until the pending runtime tests have been completed.

---

What Was Fixed

The v8 audit addressed the following issues.

MCP bridge integration

- Restored the "mcp-bridge" Git submodule.
- Reconnected the bridge to the upstream "ue5-mcp-bridge" repository.
- Installed the bridge's production npm dependencies without development dependencies.
- Removed the nested ".git" directory from the bundled bridge directory.
- Added the MCP bridge's "node_modules" directory to plugin filtering.
- Preserved the MCP bridge as a Git submodule rather than treating the bridge source as ordinary plugin files.

Unreal Engine module dependencies

- Added the required "LevelEditor" dependency.
- Made "EditorScriptingUtilities" a required dependency.
- Removed unused or deprecated module dependencies:
  - "EditorStyle"
  - "Sockets"
  - "Networking"

Plugin metadata and resources

- Fixed the icon filename casing:
  - "icon128.png"
  - changed to "Icon128.png"
- Removed the unused "ScriptExecutionTypes.h".
- Removed the associated empty directory.
- Kept "CLAUDE.md.default" as the user-facing template.
- Maintained the plugin descriptor at Unreal Engine 5.7.0.
- Added a static Unreal Engine version check through "UnrealClaudeConstants.h".

Authentication and security

- Made the Authorization header handling case-insensitive.
- Improved authentication handling between the Unreal plugin and MCP bridge.
- Added token cleanup during shutdown.
- Improved token generation using a cryptographically secure random number generator.
- Maintained permission controls around script execution.
- Kept dangerous scripting and console tools hidden from the model by default.

MCP configuration

- Reworked MCP configuration generation to use "FJsonObject".
- Improved configuration handling for the configured MCP server port.
- Updated the MCP status endpoint to report version "1.5.1".

Request and task handling

- Added unique prompt files for concurrent requests.
- Increased protection against excessive Claude process stdout output with a 32 MiB limit.
- Improved task worker behavior so workers wait on a wake event instead of repeatedly polling.
- Improved Live Coding wait behavior so the game thread continues to receive required processing while waiting.

Tool visibility

- Established a single source of truth in C++ for hidden MCP tools.
- Kept the following tools hidden from the model by default:

execute_script
run_console_command
cleanup_scripts
get_script_history

These tools remain callable by exact name and continue to pass through the C++ permission system.

The "run_console_command" tool is especially sensitive because it can reach the Python interpreter through commands such as "py". Unhiding this tool should only be done in trusted environments.

Build system

- Updated "BuildPlugin.sh".
- Removed the deprecated "-Rocket" argument.
- Removed the Windows Bash fallback.
- Updated the build process to fail when a required Unreal Engine installation is unavailable.
- Updated CI behavior so missing Unreal Engine configuration does not silently produce a false successful build.

Installation documentation

- Updated macOS installation URLs.
- Reviewed Linux and macOS installation instructions.
- Updated documentation around MCP bridge installation and configuration.

---

What Was Added or Improved

The remediation work also added or strengthened several areas.

Dynamic Unreal Engine 5.7 context

The MCP bridge includes a dynamic context system for Unreal Engine 5.7 API information.

The system supports context queries covering areas such as:

- Animation
- Blueprint
- Slate
- Actors
- Assets
- Replication

The "unreal_get_ue_context" tool provides API context on demand.

MCP server

UnrealClaude includes an MCP server with 20+ tools for interacting with Unreal Engine.

Tool categories include:

- Actor manipulation
- Level management
- Blueprint editing
- Animation Blueprint editing
- Asset management
- Character configuration
- Material operations
- Enhanced Input
- Project context
- Viewport capture
- Output log access
- Script execution
- Console operations
- Async task processing

Async task processing

Long-running operations are handled through an asynchronous task system.

This reduces the risk of requests timing out while Unreal Engine performs longer operations.

Project context

UnrealClaude gathers project information for Claude, including:

- Source modules
- Module dependencies
- Enabled plugins
- Project settings
- Recent assets
- Custom "CLAUDE.md" instructions
- Available project information

The default prompt receives a compact project summary. Detailed information remains available through MCP tools.

Session persistence

Conversation history is stored in:

Saved/UnrealClaude/

Sessions are restored when the editor is reopened.

Script execution permissions

Script execution remains permission-gated by default.

The following execution categories are protected:

- Python
- C++
- Console commands
- Editor Utility scripts

The default behavior is deny-by-default.

An optional Project Settings control allows trusted environments to enable automatic approval.

---

What Still Needs To Be Fixed or Validated

The remediation pass does not mean the plugin is fully validated.

The following work remains.

1. Unreal Engine 5.7 runtime testing

The plugin has not yet been tested inside a live Unreal Engine 5.7 editor.

This is the highest-priority remaining task.

The first test should confirm:

- Plugin compilation
- Plugin loading
- Editor startup
- Claude Assistant panel
- Claude Code authentication
- MCP server startup
- MCP tool registration
- MCP request handling
- Project context collection
- Session persistence

2. MCP runtime validation

The MCP bridge needs to be tested against a running Unreal Engine 5.7 instance.

Tests should verify:

- Tool discovery
- Tool registration
- Parameter translation
- Authentication
- Status endpoint
- Project context
- Actor operations
- Level operations
- Blueprint operations
- Asset operations
- Enhanced Input operations
- Material operations
- Animation Blueprint operations
- Async task execution

3. Blueprint testing

Blueprint functionality still requires runtime validation.

The project previously identified Blueprint editing and Animation Blueprint functionality as areas where bugs were possible.

These systems should not be considered fully reliable until tested against real UE 5.7 projects.

4. Live Coding testing

The Live Coding integration needs testing inside Unreal Engine 5.7.

Testing should include:

- C++ compilation
- Successful Live Coding reload
- Long-running compilation
- Game-thread responsiveness
- Error handling
- Claude requests during compilation

5. Platform testing

The plugin targets:

- Windows Win64
- Linux
- macOS Apple Silicon

Each platform still requires real-world validation.

A successful source audit does not replace platform-specific runtime testing.

6. Build validation

The build scripts and CI configuration have been updated, but the plugin still needs to be built against a real Unreal Engine 5.7 installation.

The required build should confirm:

UnrealClaude.uplugin
        ↓
Unreal Engine 5.7 BuildPlugin
        ↓
Successful packaged plugin
        ↓
Installation into a UE 5.7 project
        ↓
Successful editor startup

7. Additional bug fixing

Runtime testing is expected to expose issues not visible through static source inspection.

Any failures found during UE 5.7 testing should be documented and tracked separately from the completed v8 remediation work.

---

Known Limitations

Unreal Engine version

Currently supported:

Unreal Engine 5.7

The plugin descriptor is locked to:

5.7.0

Unreal Engine 5.5 and 5.8 are not currently supported.

Potential version-specific work includes:

- Animation Blueprint / AnimGraph API differences
- HTTP server changes
- Editor module changes
- Enhanced Input changes
- Live Coding availability
- Slate API differences
- Asset Registry API differences

A central version check is located in:

UnrealClaude/Source/UnrealClaude/Public/UnrealClaudeConstants.h

---

Overview

UnrealClaude integrates the Claude Code CLI directly into the Unreal Engine 5.7 Editor and provides an MCP server for Unreal Engine editor operations.

<p align="center">
  <img width="45%" height="400" alt="Screenshot in editor chat" src="https://github.com/user-attachments/assets/5eff6f0d-8900-485c-b692-141bfb45d397" />
  <img width="45%" height="500" alt="Screenshot claude code" src="https://github.com/user-attachments/assets/abcd41ce-7caf-4e7b-87b8-39a406d29cd5" />
</p>Key Features

- Native Editor Integration
- Claude Code CLI integration
- MCP server with 20+ tools
- Dynamic Unreal Engine 5.7 context
- Blueprint editing
- Animation Blueprint editing
- Level management
- Asset management
- Actor manipulation
- Enhanced Input management
- Material operations
- Character configuration
- Async task queue
- Script execution
- Session persistence
- Project-aware context
- Claude Code authentication
- Permission-controlled script execution

---

Prerequisites

1. Install Claude Code CLI

npm install -g @anthropic-ai/claude-code

2. Authenticate Claude Code

claude auth login

This opens a browser for authentication with your Anthropic account or API access.

3. Verify Installation

claude --version
claude -p "Hello, can you see me?"

---

Installation

Step 1: Clone and Build

This plugin must be built from source for your platform and Unreal Engine version.

No prebuilt binaries are included.

Clone the repository with its MCP bridge submodule:

git clone --recurse-submodules https://github.com/Apollo-dev-ops/UnrealClaude.git

If you already cloned the repository without submodules:

cd UnrealClaude
git submodule update --init --recursive

Build the plugin.

Windows

Engine\Build\BatchFiles\RunUAT.bat BuildPlugin -Plugin="PATH\TO\UnrealClaude\UnrealClaude\UnrealClaude.uplugin" -Package="OUTPUT\PATH" -TargetPlatforms=Win64

Linux

Engine/Build/BatchFiles/RunUAT.sh BuildPlugin -Plugin="/path/to/UnrealClaude/UnrealClaude/UnrealClaude.uplugin" -Package="/output/path" -TargetPlatforms=Linux

macOS

Engine/Build/BatchFiles/RunUAT.sh BuildPlugin -Plugin="/path/to/UnrealClaude/UnrealClaude/UnrealClaude.uplugin" -Package="/output/path" -TargetPlatforms=Mac

---

Step 2: Install the Plugin

Copy the built plugin into either your project or engine Plugins directory.

Option A: Project Plugin

Recommended.

YourProject/
├── Content/
├── Source/
└── Plugins/
    └── UnrealClaude/
        ├── Binaries/
        ├── Source/
        ├── Resources/
        ├── Config/
        └── UnrealClaude.uplugin

Option B: Engine Plugin

Windows:

C:\Program Files\Epic Games\UE_5.7\Engine\Plugins\Marketplace\UnrealClaude\

Linux:

/path/to/UnrealEngine/Engine/Plugins/Marketplace/UnrealClaude/

---

Step 3: Install MCP Bridge Dependencies

The MCP bridge requires its npm dependencies.

cd <PluginPath>/UnrealClaude/Resources/mcp-bridge
npm install

Do not commit "node_modules" to the repository.

---

Step 4: Launch Unreal Engine

Launch your Unreal Engine 5.7 project.

The plugin should load automatically if installed correctly.

Open:

Tools → Claude Assistant

---

Step 5: Use Claude Code

Launch Claude Code from your project environment.

The plugin communicates with Claude Code through the configured integration and MCP server.

Restart Claude Code after configuration changes where required.

---

macOS Quick Start

For full details, see "INSTALL_MAC.md" (INSTALL_MAC.md).

brew install node
npm install -g @anthropic-ai/claude-code
claude

Install the plugin into your project's "Plugins/" directory.

Then install MCP bridge dependencies:

cd YourProject/Plugins/UnrealClaude/Resources/mcp-bridge
npm install

Launch Unreal Engine 5.7 and open:

Tools → Claude Assistant

---

Linux Quick Start

For full details, see "INSTALL_LINUX.md" (INSTALL_LINUX.md).

Install required libraries:

sudo dnf install -y nss nspr mesa-libgbm libXcomposite libXdamage libXrandr alsa-lib pciutils-libs libXcursor atk at-spi2-atk pango cairo gdk-pixbuf2 gtk3

For Wayland:

sudo dnf install -y wl-clipboard

For X11:

sudo dnf install -y xclip

Configure Wayland where required:

export SDL_VIDEODRIVER=wayland
export UE_Linux_EnableWaylandNative=1

Launch:

./UnrealEditor -vulkan

---

Usage

Opening the Claude Panel

Tools → Claude Assistant

<p align="center">
  <img width="580" height="340" alt="Claude Assistant" src="https://github.com/user-attachments/assets/2087ef40-9791-4ad9-933b-2c64370344e8" />
</p>Example Prompts

How do I create a custom Actor Component in C++?

What's the best way to implement a health system using GAS?

Explain World Partition and how to set up streaming for an open world.

Write a BlueprintCallable function that spawns particles at a location.

How do I properly use TObjectPtr<> vs raw pointers in UE5.7?

Input Shortcuts

Shortcut| Action
"Enter"| Send message
"Shift+Enter"| New line in input
"Escape"| Cancel current request

---

Features

Session Persistence

Conversations are stored in:

Saved/UnrealClaude/

The plugin restores conversation history when the editor is reopened.

Project Context

UnrealClaude gathers project information including:

- Source modules
- Module dependencies
- Enabled plugins
- Project settings
- Recent assets
- Custom "CLAUDE.md" instructions

The default prompt receives a compact project summary.

Detailed project information is available through MCP tools such as:

unreal_get_project_context

---

Scripting

Claude supports permission-controlled:

- Python scripts
- C++ scripts
- Console commands
- Editor Utility scripts

The default behavior is deny-by-default.

A Project Settings option controls automatic approval.

«Security note: automatic script approval should only be enabled in trusted environments.»

Hidden scripting tools

The following tools are hidden from the model by default:

execute_script
run_console_command
cleanup_scripts
get_script_history

The C++ denylist also blocks:

py
python
keybind
setbind

These protections remain active even when automatic approval is enabled.

The hidden tool list is controlled through:

Resources/mcp-bridge/tool-router.js

Do not expose unrestricted console or Python execution to untrusted clients.

---

MCP Server

The plugin includes an MCP server with 20+ tools.

The default server port is:

3000

The server starts automatically when the editor loads.

Tool Categories

- Actor Tools
- Level Management
- Blueprint Tools
- Animation Blueprint Tools
- Asset Tools
- Character Tools
- Material Tools
- Enhanced Input Tools
- Utility Tools
- Project Context
- Async Task Queue

Dynamic UE 5.7 Context

The MCP bridge includes a dynamic context loader for Unreal Engine 5.7 API information.

Example:

unreal_get_ue_context

Supported context categories include:

- Animation
- Blueprint
- Slate
- Actor
- Assets
- Replication

---

Configuration

Project Settings

Open:

Project Settings → Plugins → Unreal Claude

Available settings include:

Auto-approve script execution

Default:

OFF

When enabled, approved script categories execute without an additional permission dialog.

Only enable this setting in trusted environments.

MCP Server Port

Default:

3000

Change the port if another application is already using it.

Restart Unreal Engine after changing the port.

The generated MCP configuration uses the configured port.

---

Custom System Prompts

Create:

CLAUDE.md

in your project root.

Example:

# My Project Context

## Architecture
- This is a multiplayer survival game
- Using Dedicated Server model
- GAS for all abilities

## Coding Standards
- Always use UPROPERTY for Blueprint access
- Prefix interfaces with I
- Use GameplayTags for ability identification

---

Allowed Tools

The default Claude Code tool configuration includes:

Read
Write
Edit
Grep
Glob
Bash

The configuration is controlled in:

ClaudeSubsystem.cpp

Example read-only configuration:

Config.AllowedTools = { TEXT("Read"), TEXT("Grep"), TEXT("Glob") };

---

How It Works

1. You enter a prompt in the editor.
2. UnrealClaude gathers Unreal Engine and project context.
3. The plugin launches Claude Code.
4. Claude Code works within the configured project directory.
5. MCP tools provide Unreal Engine editor functionality.
6. Responses are displayed in the Claude Assistant panel.
7. Conversation state is persisted for future sessions.

---

Troubleshooting

Claude CLI not found

Verify:

claude --version

Windows:

where claude

Restart Unreal Engine after installing Claude Code.

Authentication required

Run:

claude auth login

MCP Server not starting

Check whether port 3000 is available.

You can test the server with:

curl http://localhost:3000/mcp/status

Look for:

LogUnrealClaude

in the Unreal Engine Output Log.

MCP tools not available

First install bridge dependencies:

cd YourProject/Plugins/UnrealClaude/Resources/mcp-bridge
npm install

Then restart Unreal Engine.

Check the Output Log for messages similar to:

MCP Server started on http://localhost:<port>
Registered X MCP tools

Blueprint tools not working

Verify:

1. MCP bridge dependencies are installed.
2. The MCP server is running.
3. The Unreal Engine version is 5.7.
4. The relevant Blueprint operation is supported.
5. The Output Log contains no MCP or Blueprint errors.

Blueprint functionality requires further runtime testing in the current version.

Plugin does not compile

Verify:

Unreal Engine 5.7

is installed and accessible.

The plugin is currently not supported on Unreal Engine 5.5 or 5.8.

Requests hang

The request watchdog warns about requests exceeding the expected response time.

Check:

- Unreal Engine Output Log
- MCP server status
- Claude Code process
- File system access
- Cloud-synced project directories

Avoid placing active Unreal Engine projects inside OneDrive, Dropbox, or similar synchronization directories during testing.

---

Debugging the MCP Bridge

The MCP bridge is maintained as a separate repository.

For bridge-level development and testing:

cd path/to/ue5-mcp-bridge
npm install
npm test

The bridge test suite runs independently of a live Unreal Engine editor.

---

Build Verification

After making source changes, build the plugin against Unreal Engine 5.7.

./Scripts/BuildPlugin.sh /path/to/UnrealEngine

or:

UE_ROOT=/path/to/UnrealEngine ./Scripts/BuildPlugin.sh

The build script runs Unreal Engine's "RunUAT BuildPlugin" command.

The build should fail if the required Unreal Engine installation is unavailable.

A matching GitHub Actions workflow is located at:

.github/workflows/build-plugin.yml

CI requires a configured Unreal Engine 5.7 environment.

---

Testing Roadmap

The next development stage should focus on runtime validation rather than additional feature expansion.

Phase 1: Build

- [ ] Build plugin against UE 5.7
- [ ] Package plugin
- [ ] Install into clean UE 5.7 project

Phase 2: Startup

- [ ] Launch editor
- [ ] Confirm plugin loads
- [ ] Open Claude Assistant
- [ ] Confirm no startup errors

Phase 3: Claude Integration

- [ ] Authenticate Claude Code
- [ ] Send basic prompt
- [ ] Confirm response streaming
- [ ] Confirm session persistence

Phase 4: MCP

- [ ] Confirm MCP server starts
- [ ] Confirm authentication
- [ ] Confirm tool registration
- [ ] Test project context
- [ ] Test actor tools
- [ ] Test level tools
- [ ] Test asset tools

Phase 5: Blueprint

- [ ] Create Blueprint
- [ ] Add variables
- [ ] Add functions
- [ ] Add nodes
- [ ] Modify pins
- [ ] Query nodes
- [ ] Test Animation Blueprint operations

Phase 6: Advanced Systems

- [ ] Test Enhanced Input
- [ ] Test materials
- [ ] Test character configuration
- [ ] Test Live Coding
- [ ] Test script permissions
- [ ] Test async task handling

Phase 7: Platform Testing

- [ ] Windows
- [ ] Linux
- [ ] macOS Apple Silicon

---

Contributing

Current Development Priorities

The project is currently focused on validation and stabilization.

Priority areas:

1. Unreal Engine 5.7 runtime testing
2. MCP integration testing
3. Blueprint testing
4. Live Coding testing
5. Platform validation
6. Runtime bug fixing
7. Documentation updates based on test results

Additional MCP tools are not currently the primary focus.

The existing toolset should first be validated before expanding its scope.

Build Check

After making changes:

./Scripts/BuildPlugin.sh /path/to/UnrealEngine

or:

UE_ROOT=/path/to/UnrealEngine ./Scripts/BuildPlugin.sh

Confirm the plugin builds successfully before submitting changes.

---

License

MIT License.

See "LICENSE" (UnrealClaude/LICENSE).

---

Credits

- Built for Unreal Engine 5.7
- Integrates with Claude Code by Anthropic
- MCP bridge integration based on "ue5-mcp-bridge" (https://github.com/Natfii/ue5-mcp-bridge)

---

Current Development Status

UnrealClaude has completed its current source-level audit and v8 remediation pass.

The next milestone is real-world Unreal Engine 5.7 testing.

Until those tests are complete, the project should be treated as:

AUDITED
        ↓
REMEDIATED
        ↓
BUILD VALIDATION PENDING
        ↓
RUNTIME TESTING PENDING
        ↓
BUG FIXING
        ↓
RELEASE VALIDATION

The current codebase should not be described as fully tested or production-ready until the runtime validation stage has been completed.
