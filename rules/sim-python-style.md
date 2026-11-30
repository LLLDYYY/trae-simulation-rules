---
alwaysApply: false
description: 当编写、修改或运行用于数值仿真/建模的 Python 脚本（*.py）时使用。
---

# 仿真建模 Python 脚本风格

- 使用 `argparse` 或集中配置文件管理参数，避免硬编码路径。
- 文件路径使用 `pathlib.Path`，兼容 Windows 路径。
- 调用外部仿真 API 时使用 `try/finally` 确保释放资源或关闭会话。
- 关键步骤打印日志（阶段名、参数、耗时），便于复现与排查。
- 不静默吞异常；捕获后记录上下文再抛出或转为明确错误。
- 输出数据统一写入 `agent_work/<时间戳>/results/`。