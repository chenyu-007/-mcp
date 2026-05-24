# Douyin MCP Server

This is the MCP server used by the Douyin-to-LLM-Wiki raw workflow.

## Tools

- `parse_douyin_video_info`: parse Douyin title, video ID, and no-watermark URL.
- `get_douyin_download_link`: return the no-watermark playable/download URL.
- `extract_douyin_text`: ask DashScope / Aliyun Bailian to transcribe the video URL.

## Install

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -U pip
.\.venv\Scripts\python.exe -m pip install -e .
```

## Run

This server is intended to run as an MCP stdio process. The MCP client starts it with:

```text
<bundle>\mcp-server\.venv\Scripts\douyin-mcp-server.exe
```

`extract_douyin_text` requires an `API_KEY` environment variable for DashScope / Aliyun Bailian.
