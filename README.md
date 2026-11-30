# TRAE 仿真建模全局规则

一套用于 TRAE 的仿真/建模任务规则，安装后对所有项目、所有新会话生效。覆盖环境勘察、输入文件解析、建模、仿真执行与验收、Python 脚本风格等环节。

## 规则清单

| 文件 | 生效方式 | 内容 |
| --- | --- | --- |
| `rules/sim-00-core.md` | 始终生效 | 执行原则、文件与安全边界、事实与假设 |
| `rules/sim-10-environment.md` | 智能生效 | 软件/许可证勘察、依赖安装与记录 |
| `rules/sim-20-file-analysis.md` | 智能生效 | 工程/模型文件只读解析与结构化输出 |
| `rules/sim-30-modeling.md` | 智能生效 | 参数化建模、材料与边界来源、单位约定 |
| `rules/sim-40-simulation.md` | 智能生效 | 运行前检查、收敛验证、结果提取、失败处理 |
| `rules/sim-50-delivery.md` | 智能生效 | 交付物清单、验收对照、报告规范 |
| `rules/sim-python-style.md` | 智能生效 | 仿真 Python 脚本风格 |

## 安装（Windows）

> 仓库为私有仓库，clone 前需登录有权限的 GitHub 账号。

```powershell
git clone https://github.com/LLLDYYY/trae-simulation-rules.git
cd trae-simulation-rules
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

安装脚本会把 `rules\*.md` 复制到 `%USERPROFILE%\.trae-cn\user_rules`。若目标已存在同名文件，默认跳过；加 `-Force` 覆盖。

安装后**新建会话或重启 TRAE** 才会加载新规则。

## 更新

```powershell
git pull
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Force
```

## 说明

- 这是 TRAE 的**本地全局规则**，不会自动同步到云端；每台机器都需要执行一次安装。
- 云端规则需在 TRAE「设置 > 规则」中选择“云端”环境单独创建，且只对云端任务生效。
- 如果只想让某个项目使用，把 `rules\` 下的文件复制到该项目根目录的 `.trae\rules\` 并提交到仓库即可（项目级规则，需目录信任）。

## 目录

```text
trae-simulation-rules/
├── rules/          # 规则文件
├── install.ps1     # Windows 安装脚本
└── README.md
```
