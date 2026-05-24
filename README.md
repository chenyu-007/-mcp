# Douyin to LLM Wiki Raw Bundle

这个目录把“抖音链接 -> MCP 转写 -> LLM Wiki raw txt 文件”这套功能打包到一起，方便迁移到 Hermes 或其他支持 MCP / Skill 的客户端。

## 目录

```text
douyin-llm-wiki-raw-bundle/
├── mcp-server/      # 可安装的 Python MCP server
├── skills/          # 可复制到 Hermes/Codex 的 Skill
├── config/          # MCP 配置模板，不包含真实 API key
├── scripts/         # Windows 安装与自检脚本
└── examples/        # raw txt 模板
```

## 安装 MCP Server

在 Windows PowerShell 中运行：

```powershell
cd C:\path\to\douyin-llm-wiki-raw-bundle
.\scripts\install.ps1
.\scripts\verify_mcp.ps1
```

如果系统默认 `python` 不是 Python 3.10+，指定解释器：

```powershell
.\scripts\install.ps1 -Python "C:\Path\To\Python312\python.exe"
```

## 配置 MCP

把 [config/hermes-mcp.example.json](config/hermes-mcp.example.json) 中的路径和 `API_KEY` 改成你的实际值，然后放入 Hermes 的 MCP 配置位置。

Codex 用户可参考 [config/codex-mcp.example.toml](config/codex-mcp.example.toml)。

不要把真实 API key 提交到 Git。

## 安装 Skill

Hermes 侧把 `skills/` 下的目录复制或导入到 Hermes 的技能目录/技能管理器中：

- `douyin-to-llm-wiki-raw`：推荐的合并工作流 Skill。
- `douyin-mcp`：只负责抖音 MCP 工具选择。
- `llm-wiki-raw`：只负责 raw txt 文件规则。

如果只想装一个，优先装 `douyin-to-llm-wiki-raw`。

## 工作流

1. 用户发抖音分享链接。
2. Agent 使用 `douyin-mcp` MCP server：
   - `parse_douyin_video_info`
   - `extract_douyin_text`
3. Agent 在 LLM Wiki 中写入：

```text
<LLM_WIKI_ROOT>\raw\files\douyin\YYYY-MM-DD\YYYY-MM-DD-<video-id>-<short-title>.txt
```

4. raw txt 只包含元数据和原始转写，不写总结、不更新正式 `wiki/`，除非用户明确要求 ingest。

## 迁移时需要改的地方

- MCP command 路径。
- `API_KEY`。
- Skill 中的 `<LLM_WIKI_ROOT>`，或者让 Hermes 每次从用户项目上下文中确定。
