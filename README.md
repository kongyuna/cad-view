# cad-view V0.1.1

[下载 Apple 芯片 Mac 完整包](https://github.com/kongyuna/cad-view/releases/download/v0.1.1/cad-view-v0.1.1-macos-arm64.zip) · [发布页](https://github.com/kongyuna/cad-view/releases/tag/v0.1.1)

请下载上方 ZIP。GitHub 的 Source code 归档仅包含 Skill 和说明，运行时随 Release 附件提供。暂不支持 Windows、Intel Mac 和 Linux。

## 直接看图

1. 将 ZIP 解压到自己可写的固定目录，保留整个 CAD-View 文件夹。
2. 双击「打开图纸.command」并选中二维 DWG。首次需联网获取约 2.5 MB 的第三方组件，随后可离线看图。无需安装 Python、Node.js 或手动启动服务。
3. 浏览器会打开整张图纸，可缩放、查找图框和测量。关闭时回到终端按回车。推荐使用支持 WebGL 的 Chrome。

安装包未经 Apple 公证。若系统提示无法验证开发者，请先核对发布页 SHA-256 和来源，按本机安全策略决定是否允许打开。受管理设备可能无法运行。

## 接入 AI 助手

退出要配置的助手，双击「接入助手.command」，选择 codex、dsh（DeepSeek Harness）或 workbuddy，再选允许助手读取的工程目录。仅授权需要的目录及其子目录。首次使用 DeepSeek Harness 需先完成桌面端初始化。重启助手，新建会话后说「用 cad-view 打开 示例.dwg」。将文件名换成项目内的相对路径。在该会话的浏览器中框选并提交，再回到同一会话提问。独立打开的看图窗口与助手会话相互独立。

接入程序在所选助手的用户配置中增加 cad_view stdio 入口，已有配置文件会先就地备份，若有不同的同名配置或 Skill 则停止。Codex 和 dsh 使用 ~/.agents/skills/cad-view，WorkBuddy 使用 ~/.workbuddy/skills/cad-view。连接成功后请勿移动文件夹。更换工程目录可重新运行接入程序。WorkBuddy 原生 MCP 可直接使用，旧版备用脚本 workbuddy.sh 另需 Node.js 和 mcporter。

图纸解析与查看在本机进行。使用 AI 会将请求的证据交给所选助手，需遵守项目保密约定。data 下包含授权路径、缓存和会话，请勿转发已使用的目录。只分享原始 ZIP。仅使用 Noto 开放字体，SHX 字形和部分标注可能与原图不同。测量请复核单位与比例。

## 组件与许可

项目自有代码采用 [MIT + NO CLAUDE (MITNC-1.0)](LICENSE)。第三方组件按各自许可分发，参见 notices、runtime/lib/python3.12/LICENSE.txt 和各 dist-info 目录。内置 CPython 3.12.13、ezdwg 0.12.12+v0.10、DWG Evidence MCP 和本机查看器。查看器首次启动通过 HTTPS 从 registry.npmjs.org 获取 @mlightcad/libredwg-converter 3.15.14（GPL-3.0），失败时尝试 registry.npmmirror.com。启动器固定 SHA-256 并校验三个文件，不执行 npm 安装脚本。下载请求不包含图纸。
