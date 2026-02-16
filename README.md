# OpenClawKB（精简范围）

本项目是针对 `clawd.org.cn` 的精简知识库，范围仅包含：

- 快速开始：`https://clawd.org.cn/start/getting-started.html`
- 技能市场：`https://clawd.org.cn/market/`（并结合 skills/clawdhub 文档补全可执行内容）

## 交付内容

- 可视化页面：`index.html`
- 结构化数据：`data/kb.json`
- 启动脚本：`scripts/start.sh` / `scripts/stop.sh`

## 本地运行

```bash
cd OpenClawKB
chmod +x scripts/start.sh scripts/stop.sh
./scripts/start.sh
```

默认地址：`http://<服务器IP>:18892/`

## 停止

```bash
cd OpenClawKB
./scripts/stop.sh
```

## 说明

- market 页面本身是前端动态渲染，直接抓取文本较少；知识库中的“技能市场”操作流程以官方 skills / clawdhub 文档为主。
- 所有结论都在 `data/kb.json` 中保留来源链接。
