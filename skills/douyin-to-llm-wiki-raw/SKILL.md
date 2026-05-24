---
name: douyin-to-llm-wiki-raw
description: Use when the user provides a Douyin share link and wants the video transcript, copy, or source material saved as an LLM Wiki raw file, especially when migrating this workflow to Hermes or another MCP-capable agent.
---

# Douyin to LLM Wiki Raw

## Goal

Turn a Douyin share link into a traceable LLM Wiki raw `.txt` file using the configured `douyin-mcp` MCP server.

## Required Inputs

- A Douyin share URL or share text.
- A configured `douyin-mcp` MCP server.
- `API_KEY` in the MCP server environment when transcription is needed.
- An LLM Wiki root directory. If unknown, locate an `llm-wiki` directory in the active workspace or ask the user.

## Workflow

1. Use `parse_douyin_video_info` to get `video_id`, `title`, and `download_url`.
2. Use `extract_douyin_text` to get the transcript.
3. Create this directory if needed:

```text
<LLM_WIKI_ROOT>\raw\files\douyin\YYYY-MM-DD\
```

4. Write a UTF-8 txt file:

```text
YYYY-MM-DD-<video-id>-<short-title>.txt
```

5. Use this template:

```text
Title: <video title>
Source Type: douyin-video
Source URL: <original share URL>
Captured At: YYYY-MM-DD HH:mm:ss +08:00
Published At: Unknown
Author: <if available, otherwise Unknown>
Source ID: <video_id>
MCP Tool: extract_douyin_text
Tags: <hashtags if available>
Download URL: <download_url if available>

---

Raw Text:
<transcript text>
```

## Boundaries

- Do not write summaries or opinions into the raw txt file.
- Do not update formal `wiki/` pages unless the user explicitly asks to ingest the raw source.
- Do not use browser cookies. The MCP server parses public share pages.
- Do not use a WebUI endpoint when MCP tools are available.

## Hermes Notes

Hermes should use its MCP client integration to call the tools. If a skill mentions Claude/Codex tool names, map them to Hermes equivalents:

- File read: `read_file`
- File write: `write_file`
- Patch/edit: `patch`
- Terminal: `terminal`
- Skill loading: `skill_view`

## Completion Response

Report:

- Video title and ID.
- Raw file absolute path.
- Whether transcription succeeded.
- Any uncertain metadata fields left as `Unknown`.
