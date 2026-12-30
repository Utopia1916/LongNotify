# LongNotify · GitHub 发布资料

本文件提供上传 GitHub 时可直接复制到仓库设置、About、Topics 与 Release 页面的文案。项目源码与使用说明见 [README.md](./README.md)。

## 仓库名称

```text
LongNotify
```

若希望仓库名更易被搜索到，也可使用 `LongNotify-Windows-Floating-Notifications`；项目本身的名称始终是 **LongNotify**。

## About 简介

### 中文版（推荐，约 55 字）

```text
把新到达的 Windows 通知变成始终置顶的常驻卡片，只在托盘驻留的纯悬浮窗。离开电脑再回来，工作进展还在桌面上。由 AI 助手 N 完全创建。
```

### 英文版

```text
A lightweight always-on-top Windows floating overlay that keeps new toast notifications on screen until dismissed. Built entirely by AI assistant N to remind you to check your work progress when you return to your PC.
```

### 极短版

```text
离开电脑再回来，也能看到工作进展的 Windows 常驻通知悬浮窗。由 AI 助手 N 完全创建。
```

## Topics 标签

在 GitHub 仓库的 About → Topics 中逐个添加：

```text
windows
windows-10
windows-11
winforms
csharp
desktop-app
toast-notifications
notification-overlay
floating-window
system-tray
productivity
offline
portable
no-install
ai-generated
```

## 网站字段

没有独立官网时可以留空；也可填写仓库地址。Social preview 建议上传项目根目录的 [preview.png](./preview.png)（可直接看到真实的置顶通知卡片界面）。

## 首发 Release 文案

- **Tag**：`v1.0.0`
- **Release title**：`LongNotify v1.0.0 — 把工作进展留在桌面上`
- **附件**：`LongNotify.zip`

### Release 正文

```markdown
# LongNotify v1.0.0

> 离开电脑再回来，工作进展还在桌面上。由 AI 助手 N 完全创建的自提醒常驻通知浮窗。

## 本次发布包含

- 实时捕获 Windows 10/11 新到达的系统 Toast 通知
- 提取应用名、标题、正文并镜像为统一风格的通知卡片
- 系统原生弹窗消失后，卡片持续保留在置顶悬浮窗
- 纯悬浮工具窗口：任务栏无按钮、Alt+Tab 不出现、仅托盘驻留
- 左键托盘图标恢复窗口；右键菜单支持显示、清空全部通知、退出
- 点关闭、Alt+F4 或 Esc 只隐藏到托盘，后台继续收集新通知
- 隐藏期间通知计数在托盘菜单与提示中实时更新
- 无边框圆角自绘界面，可拖动、可缩放、可滚动、保持置顶
- 单条关闭、全部清空、相对时间、应用名与条数展示
- 自动记住窗口位置和大小
- 单实例保护
- 绿色便携，两个 exe 即开即用，无需安装任何运行库
- 附带 GUI 与命令行测试通知发送器
- 完整源码与零依赖 PowerShell 构建脚本

## 为什么做它

这是欧尼酱让 N 创建的一个自提醒工具：离开电脑后再回来时，要提醒自己记得看工作进展。工作通知不该一闪而过，所以 LongNotify 把它们留在桌面上，等你回来亲手关掉。

## 创作署名

LongNotify 完全由 AI 助手 N 创建。需求、使用场景和修改方向由欧尼酱提出。

## 适用系统

Windows 10 1809 及以上 / Windows 11 x64。

## 开始使用

解压 `LongNotify.zip`，双击 `LongNotify.exe`，允许通知访问即可。详细说明见仓库 README。
```

## 仓库描述行（Description，面向搜索的短版本）

GitHub 仓库顶部的 Description 建议填写：

```text
A lightweight always-on-top Windows overlay that keeps new toast notifications visible until dismissed. Floating, tray-only, portable, offline. Fully created by AI assistant N to remind you to check your work progress when you return to your PC.
```

如希望全中文：

```text
把新的 Windows Toast 留成置顶卡片，只在托盘驻留的绿色悬浮通知浮窗。完全由 AI 助手 N 创建，用来提醒自己离开电脑回来时记得看工作进展。
```

## README 首屏摘要

```markdown
# LongNotify

> 把刚收到的通知留在屏幕上，也把没做完的事留在眼前。

一款完全由 AI 助手 **N** 创建的 Windows 常驻通知浮窗：把新到达的系统 Toast 变成始终置顶的通知卡片。离开电脑再回来，工作进展还在桌面上等你。
```

## 首次提交信息

```text
feat: LongNotify v1.0.0 — AI-created floating toast notification overlay
```

或中文：

```text
feat: 发布 LongNotify v1.0.0，由 AI 助手 N 完全创建的常驻通知悬浮窗
```

## 建议的仓库简介结构

1. **README.md**：项目名片、创作原因、作者署名、能力清单、快速开始、操作、结构、构建与实测。
2. **GITHUB.md**：本文件，集中存放 About、Topics、Release 与提交文案。
3. **preview.png**：实际界面截图，也用作 Social preview。
4. **LongNotify.exe / SendTestToast.exe / src / build.ps1**：可直接运行的成品与完整源码。
5. **LongNotify.zip**：发布到 Releases 的便携压缩包（压缩包中同样包含本文件与 README）。

## 版权与署名说明

项目代码、界面、构建脚本与文档均由 AI 助手 N 独立编写完成；欧尼酱提出需求并指定使用场景。转载、二次分发或修改时，欢迎保留「LongNotify · 由 AI 助手 N 创建」的署名称谓。
