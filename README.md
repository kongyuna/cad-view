# cad-view v0.1.0

在 Codex、DeepSeek Harness 或 WorkBuddy 中浏览本地二维 DWG。默认连续浏览整图，图框只用于定位。框选后点「提交选区」，回到对话提问。

## 安装

1. 在宿主启用本地 cad_view MCP，并配置授权图纸目录。服务须支持 drawing_task 的 browse、read 和 open 模式，开图须返回 viewer_url。此目录只包含 Skill，解析服务和查看器需单独部署。
2. [下载 v0.1.0](https://github.com/kongyuna/cad-view/releases/download/v0.1.0/cad-view-v0.1.0.zip) 并解压，复制整个 cad-view 目录到宿主的技能目录。Codex 可用 ~/.agents/skills/cad-view，WorkBuddy 可用 ~/.workbuddy/skills/cad-view，DeepSeek Harness 使用其配置的技能目录。
3. 新建会话，输入「用 cad-view 打开 结构/示例.dwg」，将示例替换为授权目录内的实际相对路径。链接仅限本机使用。

WorkBuddy 仅在已启用连接器但会话未发现工具时使用 workbuddy.sh。需要 POSIX shell、Node.js、mcporter 和 ~/.workbuddy/mcp.json 中的 cad_view 配置。

## 许可

本目录采用 [MIT + NO CLAUDE (MITNC-1.0)](LICENSE)，包含额外使用限制。许可文本来自 [the-shop/mitnc](https://github.com/the-shop/mitnc/tree/main/versions/MITNC-1.0)。
