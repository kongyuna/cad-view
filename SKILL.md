---
name: cad-view
description: 在本机用 cad_view 打开、浏览、查找和定位二维 DWG，回答用户在浏览器提交的选区或测量问题。适用于“打开地下室结构图”“解释这里”“我框好了”“回到原图”。优先使用当前 cad_view 连接。
license: LicenseRef-MITNC-1.0
metadata:
  version: "0.1.0"
---

# 看图与答疑

优先调用宿主已提供的 cad_view。若 WorkBuddy 连接器已启用而当前任务没有发现工具，且本机命令可用，可用 Skill 目录内的 workbuddy.sh 调用同一个 MCP。不要在宿主明确拒绝权限或服务被禁用时使用此方法。开图命令示例为

```sh
/bin/sh "$HOME/.workbuddy/skills/cad-view/workbuddy.sh" drawing_task '{"mode":"browse","task_id":"cad-7b13a1","path":"结构/示例.dwg"}'
```

同一任务后续调用沿用这一入口，参数依次为工具名和 JSON 对象。保留任务及视图 ID，直接用结果中的 viewer_url。当前会话无法接收图像时用局部结构化证据。禁止用临时 Python 服务替代。

1. 只用本机 cad_view 的六个工具。已有文件相对路径可直接开图。按名称选图时，先读 MCP 资源 dwg://project/drawings，按需分页。资源不可用时，请用户提供授权目录内的相对路径。重名或多张图匹配时先让用户选。不要把原件作为附件交给模型。
2. 打开图纸用 drawing_task，参数示例为 `{"mode":"browse","task_id":"cad-7b13a1","path":"结构/示例.dwg"}`。每次新开图使用新的英文数字短 ID，勿照抄示例 ID。默认模型空间，指定布局用 layout。直接把返回的 viewer_url 原样做成可点击的 Markdown 链接，提示“框选后点提交选区，回到这里提问”。记住这次的 task_id、view_id、drawing_id。只看图时不要预读图像或图元。
3. 用户说“解释这里”时，用 drawing_task 的 read 模式和原 task_id、view_id 读取最新提交。SELECTION_REQUIRED 表示还没有提交。看图页不会自动向对话发消息。多张图不明确时先核对文件。测量属于 human_input，单位未知时说明“图纸单位未确认”。
4. 仅在用户提交或明确要求定位后按需看局部。inspect_context 使用 drawing_id、seed={"type":"region","id":"回读得到的 region_id"}、extent={"mode":"bbox","bbox":[回读图像的四个边界值]}，从 limit=12 开始，按需分页。图片不可见时使用结构化证据，并告知视觉限制。文字定位用 search_evidence，参数包含 drawing_id 和 query={"kind":"text","value":"用户指定文字"}。明确核对布局、对象和范围。图纸空间只反映所查范围，视口内模型内容需另核对。默认在原图连续浏览。图框候选仅用于定位，不能用作图号或计数依据。
5. 答案附图名、布局及位置。用 drawing_task 的 open 模式传入 task_id、drawing_id、evidence_ref（可靠的 evidence_id，或本次 region_id），返回可点击的局部定位链接。无可定位对象时使用 read 返回的选区链接，指出缺口。不要把缺失、近似、截断或用户标记当作确定的工程结论。
6. 链接只供当前电脑使用，不向第三方转发。连接重启后读取已提交的原视图获取新链接，未提交则再次 browse。原图变化时重新开图，禁止沿用旧坐标。不要通过命令行另起一个随对话结束即退出的临时服务来交付链接。
