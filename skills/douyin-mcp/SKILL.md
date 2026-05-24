---
name: douyin-mcp
description: Use when the user provides a Douyin/TikTok China share link, v.douyin.com URL, iesdouyin.com URL, or asks to parse Douyin video info, get a no-watermark download link, or extract/transcribe Douyin video copy using a configured local MCP server.
---

# Douyin MCP

## Core Rule

When a user provides a Douyin link or asks to process a Douyin video, prefer the configured `douyin-mcp` MCP server tools over local scripts, WebUI endpoints, browser scraping, or manual HTTP requests.

## Tool Selection

| User intent | MCP tool |
| --- | --- |
| Identify video title, ID, or basic metadata | `parse_douyin_video_info` |
| Get a no-watermark downloadable video URL | `get_douyin_download_link` |
| Extract speech/text/copy/transcript from the video | `extract_douyin_text` |

## Expected MCP Server

The MCP server is configured as `douyin-mcp` and runs over stdio. It is launched by the MCP client on demand; it is not expected to listen on an HTTP port.

Portable command pattern:

```text
<BUNDLE_ROOT>\mcp-server\.venv\Scripts\douyin-mcp-server.exe
```

## Operating Notes

- `extract_douyin_text` requires the server environment variable `API_KEY`.
- The configured key is for DashScope / Aliyun Bailian, because the MCP implementation uses `dashscope.audio.asr.Transcription`.
- `parse_douyin_video_info` and `get_douyin_download_link` do not require the transcription API key.
- The MCP server does not read browser cookies. It relies on public Douyin share page parsing and a mobile User-Agent.
- Private videos, login-required videos, CAPTCHA, region restrictions, or changed Douyin page structure may fail.

## Do Not Confuse With

- A local WebUI such as `http://localhost:8080/`: that is not the MCP server.
- CLI/WebUI scripts from the original upstream project: this workflow should use MCP first.

## Response Pattern

After calling the MCP tool, summarize the result plainly:

- For metadata: title, video ID, and download URL when available.
- For download links: provide the direct URL and mention that it may expire or require the same request context.
- For text extraction: provide the transcript or a concise excerpt, mention if the upstream service failed or returned no text.
