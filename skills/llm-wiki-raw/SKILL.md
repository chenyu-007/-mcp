---
name: llm-wiki-raw
description: Use when the user asks to create, save, archive, stage, or prepare a raw file for their LLM Wiki, or mentions llm-wiki raw, raw source, source record, transcript raw file, or knowledge-base ingestion.
---

# LLM Wiki Raw

## Core Rule

When saving source material for the user's LLM Wiki, create a plain raw artifact first. Do not turn it into a `wiki/` page unless the user explicitly approves ingestion.

Target root is project-specific:

```text
<LLM_WIKI_ROOT>\raw
```

If the root is unknown, inspect the active project for an `llm-wiki` directory or ask the user for `LLM_WIKI_ROOT`.

## Placement

| Material | Path |
| --- | --- |
| Generated transcript or copied text source | `raw/files/<source-type>/YYYY-MM-DD/` |
| Source metadata record for web, paper, or docs | `raw/sources/YYYY-MM-DD-short-title.source.md` |
| Bulk exports awaiting review | `raw/inbox/<origin>/...` |

For Douyin transcripts, use:

```text
raw/files/douyin/YYYY-MM-DD/YYYY-MM-DD-<video-id>-<short-title>.txt
```

## TXT Template

Use UTF-8 `.txt` and include metadata before the raw text:

```text
Title: <source title>
Source Type: douyin-video | web-page | note | transcript | other
Source URL: <original URL>
Captured At: YYYY-MM-DD HH:mm:ss +08:00
Published At: <if known, otherwise Unknown>
Author: <if known, otherwise Unknown>
Source ID: <video id / page id / document id, if available>
MCP Tool: <tool name, if applicable>
Tags: <comma-separated tags, if available>

---

Raw Text:
<verbatim transcript or copied source text>
```

## Rules

- Keep raw text close to the source. Do not add interpretation, critique, or synthesized conclusions.
- It is okay to add metadata fields needed for traceability.
- Use `Unknown` instead of guessing missing author, publish time, or source ID.
- If the file is created from AI transcription, record the tool in `MCP Tool`.
- After writing the file, report the absolute path and the metadata fields used.
- Do not update `wiki/`, `index.md`, `llms.txt`, or `log.md` unless the user asks to ingest the raw source into the formal Wiki.
