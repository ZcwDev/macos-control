<div align="right">

[English](README.md) · **中文**

</div>

# macos-control

一个轻量的 **macOS 桌面自动化** 工具集——直接从 shell 操控真实的鼠标、键盘和屏幕。
它被打包成 [Cursor](https://cursor.com) 的 Agent Skill（`SKILL.md`），但脚本是纯 Bash，
在任意终端中也能独立使用。

无需 MCP 服务器、无需 Node、无需 Python。仅用系统工具（`screencapture`、`osascript`、
`sips`）加上 [`cliclick`](https://github.com/BlueM/cliclick) 来做精确的鼠标/键盘事件。

> ⚠️ **安全警告。** 这些脚本会移动你的真实光标、按下真实按键、并截取屏幕。只运行你看得懂的
> 代码。任何驱动 GUI 的工具，在窗口未聚焦时都可能点错地方——请逐步检查每个动作。避免破坏性
> 操作，绝不要让它输入敏感信息。

## 功能

- 📸 截图（降采样 JPEG，读取便宜）与局部高清"放大"
- 🖱️ 鼠标：按逻辑坐标移动、单击 / 双击 / 右键
- ⌨️ 键盘：输入文本、发送快捷键（`cmd c`、`return`、方向键……）
- 🪟 应用控制：激活应用、读取前台应用 / 窗口 / 鼠标 / 屏幕尺寸

它为 AI agent 的 **观察 → 操作 → 验证** 循环而设计，但每个脚本都可手动使用。

## 环境要求

- macOS（Apple Silicon 或 Intel）
- [`cliclick`](https://github.com/BlueM/cliclick)：`brew install cliclick`
- 在 **系统设置 → 隐私与安全性** 中，为控制方应用（如 Cursor、终端、iTerm）授予：
  - **屏幕录制**（用于截图）
  - **辅助功能**（用于点击 / 按键）

## 安装

### 作为 Cursor 技能
```bash
git clone https://github.com/ZcwDev/macos-control.git
cp -R macos-control ~/.cursor/skills/macos-control   # SKILL.md 会被自动发现
```

### 独立使用
```bash
git clone https://github.com/ZcwDev/macos-control.git
cd macos-control && chmod +x scripts/*.sh
```

## 脚本

| 脚本 | 作用 |
| --- | --- |
| `context.sh` | 前台应用、窗口标题、鼠标位置、逻辑屏幕尺寸 |
| `screenshot.sh [path]` | 降采样 JPEG 截图；打印路径 + `logical_size` |
| `zoom.sh X Y [W H]` | 目标周围高清截图（带光标），用于核对落点 |
| `move.sh X Y` | 移动鼠标，不点击 |
| `click.sh X Y [single\|double\|right]` | 在逻辑坐标点击 |
| `type.sh "text"` | 输入纯 ASCII 文本（非 ASCII 请用剪贴板） |
| `key.sh [cmd ctrl alt shift] KEY` | 按键 / 快捷键（`return`、`cmd c`、`cmd shift 4`……） |
| `app.sh "Name"` | 激活 / 聚焦某个应用 |
| `wechat-send.sh "name" "msg"` | 把整个任务压成一条命令的示例 |

## 坐标换算

坐标是**逻辑点**（`cliclick` 使用的单位）。`screenshot.sh` 会打印 `logical_size=WxH`。
请按**图像中的分数**换算，而不是原始像素（你看到的图是被缩放到一个可变尺寸的）：

```
click_x = (目标在图中的x / 图宽)  * 逻辑宽度
click_y = (目标在图中的y / 图高)  * 逻辑高度
```

对于小/相邻目标，用 `move.sh → zoom.sh → click.sh` 循环精修。

## 示例

```bash
scripts/app.sh Safari
scripts/screenshot.sh                 # 读取它，估算目标的分数位置
scripts/click.sh 735 480
scripts/type.sh "hello"
scripts/key.sh return
```

## 说明与限制

- Electron 应用（微信、飞书、Slack、VS Code）不暴露可用的辅助功能树，按控件名定位无效——
  请用截图 + 放大循环。
- `wechat-send.sh` 的坐标是针对某一窗口布局校准的；可用 `WX_SEARCH`/`WX_CONTACT`/`WX_INPUT`
  环境变量覆盖。
- 回车请用 `key.sh return`（osascript key code），不要依赖 `cliclick` 的 Return。

## 致谢与许可

- 本项目：**MIT**（见 [`LICENSE`](LICENSE)）。
- 运行时依赖 [`cliclick`](https://github.com/BlueM/cliclick)（作者 Carsten Blüm，BSD-3-Clause），
  需单独安装——本仓库不打包它。
