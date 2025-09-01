# 🚀 RunCommand 命令执行通知工具

[![GitHub stars](https://img.shields.io/github/stars/wangb335/RunCommand)](https://github.com/wangb335/RunCommand/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/wangb335/RunCommand)](https://github.com/wangb335/RunCommand/network)
[![GitHub issues](https://img.shields.io/github/issues/wangb335/RunCommand)](https://github.com/wangb335/RunCommand/issues)
[![GitHub license](https://img.shields.io/github/license/wangb335/RunCommand)](https://github.com/wangb335/RunCommand/blob/main/LICENSE)
[![Bash](https://img.shields.io/badge/language-Bash-green.svg)](https://www.gnu.org/software/bash/)

> 🌟 这是一个强大的命令执行工具，可以运行命令并通过飞书机器人自动发送执行结果通知。无论您是在执行长时间运行的任务、批处理脚本还是关键操作，它都能让您实时了解执行状态！

## 📋 功能特点

- 🔔 **实时通知** - 通过飞书机器人发送命令执行结果
- 📊 **详细信息** - 包含开始时间、结束时间、运行耗时和退出码
- 📝 **完整日志** - 捕获并展示标准输出和标准错误
- 🎨 **美观界面** - 使用飞书卡片消息，直观展示执行结果
- 🔄 **自动化友好** - 适合集成到自动化工作流程中

## 📥 安装方法

### 从 GitHub 克隆

```bash
# 克隆仓库
git clone https://github.com/wangb335/RunCommand.git

# 进入项目目录
cd RunCommand

# 添加执行权限
chmod +x RunCommand.sh
```

### 直接下载

```bash
# 使用 curl 下载
curl -O https://raw.githubusercontent.com/wangb335/RunCommand/main/RunCommand.sh

# 添加执行权限
chmod +x RunCommand.sh
```

## 🛠️ 使用方法

### 基本用法

```bash
./RunCommand.sh [您的命令]
```

### 示例

```bash
# 执行简单命令
./RunCommand.sh ls -la

# 执行复杂命令
./RunCommand.sh "find /var/log -name '*.log' -mtime -1"

# 执行脚本
./RunCommand.sh ./your_script.sh
```

## 📊 功能说明

| 功能 | 描述 |
|------|------|
| 命令执行 | 执行任意 shell 命令并捕获输出 |
| 日志记录 | 自动保存标准输出和标准错误到日志文件 |
| 执行时间统计 | 精确记录命令开始时间、结束时间和总耗时 |
| 状态通知 | 根据命令退出码发送成功/失败通知 |
| 飞书集成 | 通过飞书机器人 webhook 发送美观的卡片消息 |

## 📁 输出文件

| 文件 | 路径 | 描述 |
|------|------|------|
| 运行时日志 | `/tmp/longtask-XXXXXXXXXX/runtime.log` | 记录脚本运行时信息 |
| 标准输出 | `/tmp/longtask-XXXXXXXXXX/stdout.log` | 捕获命令的标准输出 |
| 标准错误 | `/tmp/longtask-XXXXXXXXXX/stderr.log` | 捕获命令的标准错误 |
| 执行时间 | `/tmp/longtask-XXXXXXXXXX/time` | 记录命令执行耗时 |

## 🔄 工作流程

```mermaid
flowchart TD
    A[开始执行] --> B[记录开始时间]
    B --> C[执行用户命令]
    C --> D[捕获标准输出和错误]
    D --> E[记录结束时间]
    E --> F{检查退出码}
    F -->|成功| G[生成成功通知]
    F -->|失败| H[生成失败通知]
    G --> I[发送飞书通知]
    H --> I
    I --> J[结束]
```

## ⚙️ 配置说明

您可以通过修改脚本开头的变量来自定义工具行为：

```bash
# 飞书机器人 webhook 地址
FeiShu_url="https://open.feishu.cn/open-apis/bot/v2/hook/your-webhook-token"

# 日志根目录，默认为 /tmp
LOGROOT="${LOGROOT:-/tmp}"
```

## ⚠️ 注意事项

- 🔒 **安全性** - 确保不要执行可能危及系统安全的命令
- 📡 **网络** - 确保服务器能够访问飞书 API
- 🔑 **权限** - 脚本需要有执行指定命令的权限

## 🙋 常见问题

- **Q: 如何更改飞书机器人地址？**  
  A: 编辑脚本开头的 `FeiShu_url` 变量。

- **Q: 日志文件保存在哪里？**  
  A: 默认保存在 `/tmp/longtask-XXXXXXXXXX/` 目录下，可通过 `LOGROOT` 环境变量修改。

- **Q: 如何在通知中@所有人？**  
  A: 脚本已内置此功能，飞书通知会自动 @所有人。
