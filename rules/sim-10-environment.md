---
alwaysApply: false
description: 当任务涉及探索本机仿真软件、检查安装路径、确认许可证、安装 Python 包或配置 MCP/skill 时使用。
---

# 环境勘察与依赖管理规则

## 已知软件清单
本项目已知的仿真相关软件安装路径如下。该清单可扩展，且**必须逐一实际验证**，不得因路径存在就假设可直接调用：

- Lumerical：`D:\Program Files\Lumerical\v241\bin`
- Ansys HFSS / AnsysEM：`D:\Program Files\AnsysEM\v241\Win64`
- COMSOL：`D:\COMSOL63\Multiphysics\bin\win64`
- MATLAB：`D:\Program Files\MATLAB\R2024b\bin`

如任务需要其他软件（如 MEEP、Tidy3D、CST、OpenFOAM、Abaqus 等），先在环境中查找，未找到再考虑安装或询问用户。

## 验证要求
- 检查主程序、命令行工具、官方 Python/MATLAB API、许可证工具是否存在。
- 记录实际版本、可执行路径、可用 API、许可证结论。
- 不得假设 PATH 已配置；优先在当前会话或项目脚本中临时设置。
- 验证结果写入 `environment_report.md`，每个软件一节：路径、版本、API、许可证、可用命令、限制。

## 依赖安装授权
- 优先使用已有软件与 API；只有在确实必要时才安装新依赖。
- 安装前说明：用途、来源、版本、是否隔离环境。
- 使用项目级虚拟环境（如 `.venv`）或 conda 环境，不污染全局 Python。
- 记录到 `dependency_log.md`：名称、版本、来源、安装命令、验证结果、失败回退方案。
- 安装失败时回退到已有能力，并在报告中记录。