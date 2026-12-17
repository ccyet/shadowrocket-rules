# shadowrocket-rules

个人 Shadowrocket 规则仓库。配置文件只引用本仓库的链接。

## 目录

| 路径 | 作用 | 谁维护 |
|---|---|---|
| `Spark.conf` | 主配置，手机端通过 update-url 自动更新 | 自己 |
| `rules/custom/*.list` | 自定义规则（直连、代理、住宅IP、Tailscale 等） | 自己 |
| `rules/upstream/*.list` | 上游规则的副本 | GitHub Actions 每日自动同步 |
| `sources.txt` | 上游规则源清单 | 自己 |

## 常用操作

- **加一条域名规则**：编辑 `rules/custom/` 下对应文件，加一行如 `DOMAIN-SUFFIX,example.com`（列表里不写策略名）。
- **换掉 / 删除上游源**：改 `sources.txt`，推送后会自动重新同步。
- **手动同步**：GitHub 仓库 → Actions → Sync upstream rules → Run workflow。
- **手机端生效**：Shadowrocket → 配置 → 对应配置 → 更新（规则集也可在规则页下拉刷新）。

## 首次导入

Shadowrocket → 配置 → 右上角 + → 粘贴：

```
https://raw.githubusercontent.com/ccyet/shadowrocket-rules/main/Spark.conf
```

> 本仓库公开，不要提交 MITM 证书或任何密码。
