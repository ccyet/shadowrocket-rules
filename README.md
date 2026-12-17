# shadowrocket-rules

个人 Shadowrocket 规则仓库。配置文件只引用本仓库的链接。

## 目录

| 路径 | 作用 | 谁维护 |
|---|---|---|
| `ccrocket.conf` | 主配置，手机端通过 update-url 自动更新 | 自己 |
| `rules/custom/*.list` | 自定义规则（直连、代理、Claude、TikTok、Tailscale 等） | 自己 |
| `rules/upstream/*.list` | 上游规则的副本 | GitHub Actions 每日自动同步 |
| `sources.txt` | 上游规则源清单 | 自己 |

## 常用操作

- **加一条域名规则**：编辑 `rules/custom/` 下对应文件，加一行如 `DOMAIN-SUFFIX,example.com`（列表里不写策略名）。
- **换掉 / 删除上游源**：改 `sources.txt`，推送后会自动重新同步。
- **手动同步**：GitHub 仓库 → Actions → Sync upstream rules → Run workflow。
- **手机端生效**：Shadowrocket → 配置 → 对应配置 → 更新（规则集也可在规则页下拉刷新）。

## 策略组设计（换机场也能用）

配置里不写任何具体节点名，只按名称关键词筛选：

| 节点组 | 匹配关键词 | 说明 |
|---|---|---|
| 美国节点 | 🇺🇸 / 美国 / 美國 / United States / US / USA | 自动测速 |
| 住宅节点 | IPRoyal / 住宅 / 家宽 / 原生 / Residential | 手动选择 |
| Tailscale | tailscale | 没有该节点的人不受影响 |

业务组：Claude、TikTok 默认走住宅节点；人工智能默认走美国节点；苹果默认直连；其余境外流量走首页选中的节点（PROXY）。
节点组为空时，在 Shadowrocket 首页把对应业务组切到 PROXY 即可。

## 首次导入

Shadowrocket → 配置 → 右上角 + → 粘贴：

```
https://raw.githubusercontent.com/ccyet/shadowrocket-rules/main/ccrocket.conf
```

> 本仓库公开，不要提交 MITM 证书或任何密码。
