"""Run a checked-in Blender asset script through a local MCP for Blender bridge.

Usage: python tools/blender_mcp_run.py assets/blender/EternalGuardian/build_guardian.py
Set UVX to an absolute uvx path when it is not on PATH.
"""
import asyncio
from datetime import timedelta
import os
from pathlib import Path
import sys

from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client


async def main() -> None:
    project = Path(__file__).resolve().parents[1]
    script = (project / sys.argv[1]).resolve()
    if not script.is_relative_to(project):
        raise ValueError("Asset script must be inside this project")
    source = script.read_text(encoding="utf-8").replace("__PROJECT_ROOT__", str(project))
    env = os.environ.copy()
    # This local modelling task explicitly saves and exports project asset files.
    env.update({"BLENDER_MCP_SAFE_MODE": "0", "DISABLE_TELEMETRY": "true"})
    params = StdioServerParameters(
        command=os.environ.get("UVX", "uvx"),
        args=["mcp-for-blender"],
        env=env,
    )
    async with stdio_client(params) as (read, write):
        async with ClientSession(read, write) as session:
            await session.initialize()
            result = await session.call_tool(
                "execute_blender_code",
                {"code": source, "user_prompt": "Build and export the original project asset."},
                read_timeout_seconds=timedelta(seconds=300),
            )
            for content in result.content:
                if content.type == "text":
                    print(content.text[:4000])
            if result.isError:
                raise RuntimeError("Blender MCP asset build failed")


if __name__ == "__main__":
    asyncio.run(main())
