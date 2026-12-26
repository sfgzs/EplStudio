# EplStudio

**中文可视化桌面开发工具** —— 用中文写脚本、拖控件做界面，一键编译成 Windows 软件。

[![最新版本](https://img.shields.io/github/v/release/sfgzs/ElpStudio?label=%E6%9C%80%E6%96%B0%E7%89%88%E6%9C%AC&color=%232563eb)](https://github.com/sfgzs/ElpStudio/releases/latest)
[![下载量](https://img.shields.io/github/downloads/sfgzs/ElpStudio/total?label=%E4%B8%8B%E8%BD%BD&color=%2316a34a)](https://github.com/sfgzs/ElpStudio/releases)
[![平台](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078d4)](#二下载与安装)
[![界面语言](https://img.shields.io/badge/%E7%95%8C%E9%9D%A2%E8%AF%AD%E8%A8%80-%E4%B8%AD%E6%96%87%20%C2%B7%20English%20%C2%B7%20Bahasa-16a34a)](#三语界面实时切换)
[![控件](https://img.shields.io/badge/%E5%B7%A5%E5%85%B7%E7%AE%B1-73%20%E7%A7%8D%E6%8E%A7%E4%BB%B6-7c3aed)](#四核心能力)
[![示例](https://img.shields.io/badge/%E6%95%99%E5%AD%A6%E6%A1%88%E4%BE%8B-123%20%E4%B8%AA%E5%B7%A5%E7%A8%8B-f97316)](#六教学案例123-个)
[![许可](https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF-%E5%85%8D%E8%B4%B9%E7%94%A8%E4%BA%8E%E4%B8%AA%E4%BA%BA%E4%B8%8E%E5%95%86%E4%B8%9A-eab308)](#八许可与第三方组件)

[官方网站（简体中文）](https://ssbi.cn/) · [最新版本](https://github.com/sfgzs/ElpStudio/releases/latest) · [更新日志](CHANGELOG.md) · [Scoop 软件源](https://github.com/sfgzs/scoop-bucket) · [安装指南](https://ssbi.cn/guide.html#zh)

<p align="center">
  <img src="docs/images/ui-zh.png" alt="EplStudio 主界面（简体中文）" width="920">
</p>

> 本仓库只发布**可运行的安装包与更新包**，不包含源代码。下面从使用与架构两个角度介绍这个工具。
>
> [English](README.en.md) · [Bahasa Indonesia](README.id.md)

---

## 目录

| 章节 | 内容 |
| --- | --- |
| [一、这是什么](#一这是什么) | 定位、取舍、与低代码网页工具的区别 |
| [二、下载与安装](#二下载与安装) | 当前版本直链、安装包 / 便携版 / Scoop、SHA-256 校验 |
| [三、界面](#三界面) | 四区布局、三语实时切换、设计器 |
| [四、核心能力](#四核心能力) | 语言、控件、工业通讯、调试、发布、双后端 |
| [五、AI 助手](#五ai-助手) | 65 个工具、AI 窗体设计、能改能跑能发布 |
| [六、教学案例（123 个）](#六教学案例123-个) | 按方向分层的可运行案例 |
| [七、更新方式](#七更新方式) | 内置自更新与版本号规则 |
| [八、许可与第三方组件](#八许可与第三方组件) | 授权范围、第三方声明 |
| [九、常见问题](#九常见问题) | SmartScreen、便携版、连不上设备 |
| [十、反馈](#十反馈) | 技术支持中心与 Issues 模板 |

## 一、这是什么

EplStudio 是一个面向**工业自动化与桌面工具开发**的集成开发环境（IDE）。它的取舍很明确：

- **让不熟悉框架的人也能做出专业软件**：脚本用中文关键字，界面靠拖拽，编译和打包都是一键。
- **能直接对接现场设备**：Modbus、S7、OPC UA、MQTT、EtherNet/IP、串口、CAN 等工业协议内置为组件，属性面板填参数即可。
- **产出是真正的 Windows 程序**：不是脚本解释运行，而是编译成 EXE / DLL，可分发、可安装、可自动升级。

它**不是**低代码网页工具，也不依赖浏览器宿主：设计器、调试器、编译器宿主都在本地，离线可用。

| 你会得到 | 而不是 |
| --- | --- |
| 独立 EXE / DLL / 控制台程序 / ASP.NET Core 网页应用 | 只能在某个运行时或浏览器里打开的配置文件 |
| 73 种可拖拽控件 + 中文事件绑定 | 只能拼表单的固定模板 |
| 断点、逐语句、变量监视、编译错误定位与修复建议 | 出错只回一句「脚本执行失败」 |
| 内置自更新与安装包 / 便携包 / Scoop / MSIX 多条分发链路 | 让使用者自己找新版 |

## 二、下载与安装

**当前版本 v0.5.3（2026-12-26）**

| 产物 | 大小 | 直链 |
| --- | --- | --- |
| **安装包（推荐）** `EplStudio-Setup-0.5.3.exe` | 356.1 MB | [下载](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-Setup-0.5.3.exe) |
| **便携版** `EplStudio-0.5.3-win-x64.zip` | 347.9 MB | [下载](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-0.5.3-win-x64.zip) |

SHA-256 校验（下载后可在 PowerShell 里核对：`Get-FileHash .\EplStudio-Setup-0.5.3.exe -Algorithm SHA256`）：

```
EplStudio-Setup-0.5.3.exe        8f1b22d01eb78dbbae64444ee1171aca62f1f6b05090cdb15993b7f6d927b69d
EplStudio-0.5.3-win-x64.zip      29b40756978b02e5c89c250ae0db103ebacbde4af5ccb330d3d33d37f86a2438
```

> 安装包内含 .NET 运行时、编译器宿主、73 种控件的实现、123 个教学案例，以及为 x64 / x86 / arm64 准备的分发用安装器模板，所以体积较大；装好之后不必再下载任何运行时。

| 方式 | 步骤 |
| --- | --- |
| **安装包（推荐）** | 下载 `EplStudio-Setup-x.y.z.exe` → 双击 → 阅读许可 → 选择位置 → 完成。不需要管理员权限，自动创建桌面快捷方式与卸载项 |
| **便携版** | 下载 `EplStudio-x.y.z-win-x64.zip` → **整个 zip 解压到同一目录** → 运行 `EplStudio.App.exe`（不要只复制单个 exe） |
| **自动升级** | 软件内「帮助 → 检查更新 → 下载并安装」，退出后自动替换并重启 |
| **系统要求** | Windows 10 / 11（x64）；已自带 .NET 运行时，无需另外安装 |

默认安装位置 `%LOCALAPPDATA%\Programs\EplStudio`，卸载走「设置 → 应用」或安装目录下的 `uninstall.ps1`。历史版本与预发布版见 [Releases](https://github.com/sfgzs/ElpStudio/releases)。

### 使用 Scoop 安装（发布方软件源）

如已安装 [Scoop](https://scoop.sh/) 和 Git，可直接使用 Windows PowerShell：

```powershell
scoop bucket add eplstudio https://github.com/sfgzs/scoop-bucket
scoop install eplstudio/eplstudio
```

通过 `scoop update`、`scoop update eplstudio` 升级，`scoop uninstall eplstudio` 卸载。请将个人工程保存到安装目录之外。此软件源由发布方维护，并非 Scoop Extras 社区官方收录；v0.5.0 已通过[公开软件源安装、启动及卸载测试](https://github.com/sfgzs/scoop-bucket/actions/runs/51868819351)。

## 三、界面

主界面是典型的四区布局，所有面板都可停靠、浮动、隐藏，布局可保存：

| 区域 | 作用 |
| --- | --- |
| 左侧 | **项目**树（源码、窗体、资源、依赖）、**资源**目录、**工具箱**（按类别分组的 73 种控件） |
| 中间 | **可视化设计器**：拖控件、调属性、看设计预览；上方标签页切换代码页与窗体页 |
| 右侧 | **属性**面板（含搜索、分类、事件页）与**层次结构**（控件树，可展开/定位/重命名） |
| 底部 | **输出 / 程序控制台 / 错误列表 / 提示**，编译诊断可双击定位到行 |

非可视组件（定时器、通讯客户端、数据库连接等）在画布下方独立托盘，不挤占界面空间。右键菜单在编辑器、项目树、代码页与设计画布上逐类可用，关闭未保存的页面会先问保存 / 放弃 / 取消。

### 三语界面实时切换

「帮助 → 语言」可在**简体中文 / English / Bahasa Indonesia** 之间即时切换，无需重启：

<p align="center">
  <img src="docs/images/ui-en.png" alt="English UI" width="440">
  <img src="docs/images/ui-id.png" alt="Antarmuka Bahasa Indonesia" width="440">
</p>

- 切换会同时更新窗口标题、菜单、工具栏、面板、按钮与提示文字，并记住选择（下次启动保持）。
- 词表是 `Localization/ui-texts.tsv`（中文原文 / 英文 / 印尼语三列，一行一条）：命中的才替换，没有译文的保持中文，**不会出现空白或乱码**。
- 项目自身的名称、控件文字属于用户内容，不参与翻译。

## 四、核心能力

| 能力 | 说明 |
| --- | --- |
| **三种语言同一工程** | 中文脚本（EPL）、C#、C++ 可共存；EPL 由 Roslyn 转译为 C# 后编译 |
| **可视化设计** | 多窗体、拖拽布局、属性编辑、层次树、实时预览、控件对齐/分布/等距；画布支持 4000×4000 与 200% 缩放 |
| **工具箱 73 种控件** | 表格、树、列表、图表、趋势曲线、报警列表、仪表、条码/二维码、数值微调框、日期控件、容器布局、菜单/工具栏/状态栏、图像与媒体、数据库表/视图（共 76 个注册项，含 SQLite / MySQL 变体） |
| **工业通讯** | Modbus TCP / RTU / UDP、西门子 S7、OPC UA、欧姆龙 FINS、MQTT、EtherNet/IP（CIP）、串口、TCP/UDP、WebSocket、CAN、FTP、HTTP 代理 |
| **调试** | 断点、逐语句/逐过程/跳出、调用堆栈、变量监视、运行日志、编译错误定位与修复建议 |
| **打包发布** | 一键生成独立 EXE / DLL / 控制台 / ASP.NET Core 网页；同时产出安装包（MSI / Setup）与更新包，内置自更新 |
| **双后端编译** | 默认编译为 .NET WPF 程序；也可切换 Rust 原生后端，由 rustc 生成原生 EXE（字符串、日期、SQLite、趋势图、报警列表等桥接已接通） |
| **AI 辅助** | AI 代码助手与 AI 窗体设计，65 个工具可直接改控件属性、建嵌套布局、跑构建与发布（见下一节） |
| **教学案例** | 内置 **123 个**示例工程，从语法基础到工业看板、多窗体方案、通讯实训 |

### 工业通讯参数可直接在代码里控制

属性面板负责可视化配置，代码负责最终取值——**两者冲突时以代码为准**，方便现场调试与参数化：

```epl
// 中文属性名支持补全与悬浮说明
PLC.地址 = "127.0.0.1";
PLC.端口 = 44818;
PLC.超时 = 3000;

如果 PLC.连接() 则
    输出("已连接：" + PLC.读取("D100"))
否则
    输出("连接失败：" + PLC.错误信息)
结束如果
```

控件属性同样中英双名、设计面板能改的代码里也能读写，只读属性在编译期就被拒绝：

```epl
编辑框.文本 = "就绪";
按钮.X = 120;
按钮.Tab顺序 = 3;
按钮.启用 = 假;

// 报警列表：标签、消息、级别、值、限值、单位、时间
长整数 编号 = 报警列表.新增报警("DT-01.TEMP.HI", "温度超限", 3, 82.4, 80, "°C", "");
输出("已生成报警 #" + 编号 + "，未确认 " + 报警列表.未确认数 + " 条");
```

## 五、AI 助手

「视图 → AI 助手」打开面板，可以接入 DeepSeek、通义、智谱、Kimi、OpenRouter、本地 Ollama 或任何 OpenAI 兼容 API；密钥用 DPAPI 加密保存在本机，不随工程分发。它不只是聊天：

- **65 个工具直接操作 IDE**：读工程与源码、改编辑器、断点调试、折叠/整理文本、批量构建、一键发布、检查更新、管理窗口布局与连接器。
- **AI 窗体设计**：按描述生成控件与嵌套布局（Grid / StackPanel / DockPanel / WrapPanel / UniformGrid / Canvas / Border / GroupBox / Expander / ScrollViewer / Viewbox / Frame），校验父容器、Tab 页索引与层级循环。
- **能配工业组件**：CIP、OPC UA、TCP、串口、CAN、Modbus、FINS、MQTT、WebSocket、定时器、文件监视、数据库连接都能改端点与事件，数据库凭据不会传给模型。
- **四档权限**：完全访问 / 写操作确认 / 只读 / 仅回答；每次写操作都能在聊天流里看到「改了什么」，可撤销。

## 六、教学案例（123 个）

按能力分层组织，可在「帮助 → 学习案例」直接打开运行：

| 方向 | 例子 |
| --- | --- |
| 语言基础 | EPL 语法分课、数值/字符串/日期能力实训、异常处理、正则工作台、集合与字典 |
| 界面设计 | 多窗体传值、容器布局、选择与输入控件、Frame/Viewbox/Canvas、控件属性总览 |
| 工业通讯 | Modbus 回环与帧解析、S7 / OPC UA 读写、MQTT 工作台、WebSocket 长连接、CAN 收发、EtherNet/IP |
| 数据与业务 | SQLite 台账与分页、工业报警追溯、OEE 与 Andon、SPC 控制图、配方批次追溯、能源监测 |
| 工程化 | 更新与版本管理、NuGet 调用、测试与诊断、分层架构规范、发布流水线 |
| C# 路线 | 现代语法、异步进阶、EF Core 迁移、ASP.NET Core 本机 API、MVVM 对照 |

案例同时是「元案例」：可以在 IDE 里看到它们的源码、窗体布局与运行效果，改完即跑。

## 七、更新方式

软件内置检查更新：打开 **帮助 → 检查更新**，有新版本时直接下载安装，升级后工程与设置都会保留。

版本号遵循语义化版本（如 `0.5.2`），预发布版带 `-beta.1` 这类后缀且默认不推送；每个 Release 标题都带发布日期，一眼能看出哪个版本更新、什么时候发布。完整变更见 [CHANGELOG.md](CHANGELOG.md)。

## 八、许可与第三方组件

EplStudio 免费供个人与商业使用：可以用它开发并发布你自己的软件，**程序产出归你所有**；不允许反向工程、转售本软件或移除版权声明。软件按「现状」提供，不附带担保。

**版权**：Copyright (C) 2026 EplStudio 作者（https://github.com/sfgzs）。保留所有权利。著作权归作者所有，本工具本身不随你开发的程序一起授权；你用本软件开发的程序归你自己（协议 1.2）。

- 协议全文：[LICENSE.txt](LICENSE.txt)（安装目录内也有，安装时会先展示；程序内「帮助 → 关于 EplStudio」可点「许可协议」打开）
- 第三方组件：`THIRD-PARTY-NOTICES.txt`（AvalonEdit、NetSparkleUpdater、WebView2、NModbus、OPC UA、OpenCvSharp 等按各自许可授权）

## 九、常见问题

**首次运行提示「Windows 已保护你的电脑」？**
当前安装包未数字签名，可能触发 SmartScreen。请核对官方发布来源和上文的 SHA-256，保持 Windows 安全防护开启；如有安全警告，请停止运行并到[技术支持中心](https://ssbi.cn/support.html#zh)获取帮助。

**便携版打不开 / 提示缺少文件？**
必须把 zip **完整解压**到一个目录再运行，不能只复制 `EplStudio.App.exe`——它旁边还有运行时、编译器宿主和示例。

**检查更新提示“当前已是最新”但仍想升级？**
到 [Releases](https://github.com/sfgzs/ElpStudio/releases) 手动下载最新安装包覆盖安装，用户工程与设置不会被删除。

**通讯连不上设备？**
先用内置示例验证链路：Modbus 用「Modbus 多传输协议测试台」，S7 / OPC UA 用对应案例；确认地址、端口、站号 / NodeId 与防火墙。写操作默认关闭，需确认设备安全后显式启用。

**能编译成网页或控制台程序吗？**
可以。同一工程可选 Windows 桌面（EXE）、类库（DLL）、控制台与 ASP.NET Core 网页应用；Rust 原生后端用于需要单文件原生程序的场景。

## 十、反馈

先查阅[技术支持中心](https://ssbi.cn/support.html#zh)，也可到 [Issues](https://github.com/sfgzs/ElpStudio/issues) 描述：**版本号 + 操作步骤 + 现象 + 截图/日志**（「帮助 → 生成诊断包」可导出脱敏日志）。功能建议同样欢迎。

- 下载与版本：[Releases](https://github.com/sfgzs/ElpStudio/releases)
- 更新日志：[CHANGELOG.md](CHANGELOG.md)
- 安装指南：[ssbi.cn/guide.html](https://ssbi.cn/guide.html#zh)
