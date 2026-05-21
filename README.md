# Daily Signal 每日决策情报

> AI 驱动的每日决策情报系统。不是新闻摘要，是经过筛选的可执行信号。

🤖 由 [Hermes Agent](https://github.com/NousResearch/hermes-agent) 自动生成 — 从信息源扫描、信号筛选、深度分析到 Git 提交与推送，全链路自动化。

## 📖 阅读

👉 **最新一期**：[GitHub Pages](https://YOUR_USERNAME.github.io/YOUR_REPO_NAME/)（始终展示最新）

👉 **全部归档**：[signals/](signals/)

## 核心公式

```
价值 = (收益 × 规模) / 投入时间 > 成本
```

每条信号必须作用于公式中的某个变量，否则是噪音。

## 信号分类

| Emoji | 类型 | 作用变量 |
|-------|------|----------|
| 💰 | 收入信号 | 收益 ↑ |
| 📈 | 规模信号 | 规模 ↑ |
| ⚡ | 效率信号 | 时间 ↓ / 成本 ↓ |
| 💀 | 死亡信号 | 避坑 |
| 🆕 | 新发现 | 情报网络扩展 |

## 三道铁律筛选

1. **作用于哪个变量？** — 标不出来的扔
2. **可复制吗？** — 依赖个人光环/运气/特殊资源的扔
3. **明天能改变一个动作吗？** — 不能的扔

## 目录结构

```
signals/
└── 2026/
    ├── 05-20.md
    ├── 05-21.md
    └── ...
```

## 订阅

- GitHub: Watch this repo / RSS via `https://github.com/YOUR_USERNAME/YOUR_REPO_NAME/commits/main.atom`

## 自定义

编辑以下文件来定制你的情报系统：
- `scripts/signal-prompt.md` — 信号生成的 prompt 模板
- `scripts/sources.json` — 信息源配置
- `_config.yml` — 站点标题和描述

## License

CC BY-NC 4.0
