# Tool setup for a new developer

Dragonhaven Reborn • Studio MCP opened the local place and a separate disposable QA copy. Always rediscover IDs by filename. Reset device simulation to default. Blender MCP status call was rejected by automatic approval review at the usage limit. Used portable Blender 5.2.5 in background for the independent Bramble pass.

No credentials are stored in this project. Each developer signs into their own accounts.

## Roblox Studio MCP

Install Roblox Studio from Roblox and open `FEED_IT.rbxlx`. In Studio Assistant settings, enable Studio as an MCP server. Register the official `Roblox_Studio` MCP in Codex if it is not auto-discovered. Check `list_roblox_studios` and match the place name; Studio IDs change between sessions. Use the official local Studio tools for edits, Play tests, console inspection and screenshots. `tools/verify_project.py` compares the nine mapped sources with the saved place.

External GLB upload needs **Publish & manage assets → asset:read and asset:write** in Studio Assistant MCP Permissions, an approved upload folder, and the owner's consent because uploads create permanent account assets. These scopes were absent at this handoff. The local place is unpublished, with IDs zero. Follow Studio's `rbx-import-asset` and `rbx-permissions` guidance before attempting import; do not bypass denied scopes.

## Blender MCP

Install compatible Blender and `uvx`. Install the third-party `mcp-for-blender` add-on with `uvx mcp-for-blender install-addon`; enable it in Blender Preferences and start its local MCP server (default localhost port 9876). Register Codex with `codex mcp add blender -- uvx mcp-for-blender`. A new Codex chat may be needed for its tool list to refresh. This project contains `tools/blender_mcp_run.py` for reproducible local asset builds using the Python MCP client supplied by the package. For example, with Blender open and the add-on serving: `uvx --from mcp-for-blender python tools/blender_mcp_run.py assets/blender/EternalGuardian/build_guardian.py`. Set `UVX` if `uvx` is not on PATH. No personal install path is required by the project runner.

The current dragon draft was built in Blender 5.2.5 LTS through MCP. Its preview was rendered by Blender background mode after the live hidden process failed during rendering. The saved GLB has **not** been uploaded or inserted into Studio.

## ForgeMCP

Optional. Connect ForgeGUI through Codex with the new developer's own OAuth account; do not reuse the owner's account or tokens. Check available credits and quote the operation before generation. The original account showed 30 credits; 3D generation was 60 and therefore skipped. Do not purchase credits or publish assets without the owner's authorization.

## Optional free tools

Blender procedural modelling and native Roblox UI/parts are available. Rojo, Selene and StyLua were absent on the owner's machine; the saved place and source verifier remain the baseline workflow. Do not download large AI model weights for this project.
