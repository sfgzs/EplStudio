# 更新日志

版本号遵循语义化版本（SemVer 2.0）；带 `-beta.1` 这类后缀的是预发布版，客户端「检查更新」默认不会推送给正式用户。完整产物与校验值见 [Releases](https://github.com/sfgzs/ElpStudio/releases)。

## v0.5.3 · 2026-12-26

打包修订版：程序功能与 v0.5.2 完全一致，只改发布包里装了什么。

- 更新包与安装包不再包含 `samples` 目录下的构建残留：三处 NuGet 运行期目录（`samples\runtimes`、`samples\EplThreadingLab\runtimes`、验证临时目录内的 `runtimes`，合计约 176 MB 原生库），以及样例被本地编译后留在样例根目录的运行时 DLL 与生成的 exe（约 102 MB，含三份 58.9 MB 的 `OpenCvSharpExtern.dll` 副本）。
- 体积：更新包 501.5 MB → **347.9 MB**，安装包 485.0 MB → **356.1 MB**。剩余体积主要来自 x64 / x86 / arm64 三套分发用安装器模板（未压缩约 476 MB，应用「生成分发版」时需要）。
- 打包规则加固：`EplStudio.App.csproj` 的 samples 通配复制新增 `runtimes\`、`.codex-verify-temp\` 与样例根目录 dll / exe / pdb / deps / runtimeconfig / sourcemap 的排除项，`.gitignore` 同步登记，避免本地编译或验证样例后再次被打进发布包。

## v0.5.2 · 2026-12-26

正式版。这一版的主线是「AI 能真正改界面」与「Rust 原生后端补齐」。

**AI 与界面**

- AI 助手可配置工具箱里几乎每一个控件的属性：DataGrid、TreeView、ListBox/ListView、ComboBox、Calendar/DatePicker、TabControl、Menu/ToolBar/StatusBar、文本输入类、AlarmList、Barcode/QrCode、Gauge、TrendChart、Slider/ScrollBar/ProgressBar、Button/RepeatButton、复选/单选/切换、Image/MediaElement、布局容器与列表滚动；写入前逐项校验枚举、`#AARRGGBB` 颜色、数值范围与路径。
- AI 窗体设计支持嵌套布局：Grid、StackPanel、DockPanel、WrapPanel、UniformGrid、Canvas、Border、GroupBox、Expander、ScrollViewer、Viewbox、Frame，可用 `parentName` 建立父子关系并校验 Tab 页索引与层级循环。
- AI 可配置已有的非可视组件（CIP、OPC UA、TCP、串口、CAN、Modbus、FINS、MQTT、WebSocket、定时器、文件监视、数据库连接）与事件绑定；数据库凭据不传给模型。
- IDE 右键菜单全面完善：编辑器、项目树与资源树、代码页 / 窗体设计 / 工具窗口标签、设计画布与控件、非可视组件、层次结构树六类菜单逐一核对目标与可用状态；未保存页面关闭先问保存 / 放弃 / 取消。
- 多窗体工程里不同窗体存在同名控件时，可用「窗体名.控件名」明确指定目标窗体；重名且未限定时给出编译错误，不再静默绑到另一个窗体的控件。

**控件与属性**

- 日期控件可选范围贯通：DatePicker / Calendar 新增「最早日期」「最晚日期」，EPL 侧 `最早可选日期` / `DisplayDateStart` 等读写，预览、.NET 与 Rust 生成同步，编译期校验顺序与越界。
- TreeView 选中项与初始选择可用（按根起始深度优先索引、按标题选择、`-1` 清除）；DataGrid 补齐 `IsReadOnly`、初始选中索引、允许新增 / 删除行；ListBox / ListView 新增多选索引列表。
- NumericUpDown 数值微调框完整落地：方向键 / PageUp / PageDown / Home / End 步进、非法输入红框提示并保留上次有效值、只读「输入错误」、前景背景色同步输入框与步进按钮、`ValueChanged` 事件、区域小数格式。

**Rust 原生后端**

- 文本 `IndexOf` 改为 UTF-16 索引，新增 `LastIndexOf`、`Insert`、`Remove`，`Substring` 统一映射。
- SQLite 桥接补齐建库、迁移、备份、完整性检查、事务、单值查询、CSV 导入导出；表格控件补齐分页刷新、编辑开关、提交与撤销。
- 趋势图接通 `AddPoint` / `AddSeries` / `AddSeriesPoint(s)` / `ImportCsv` / `FitToData` / `ClearPoints`，并新增 `AddHistory` 与 `AddSeriesHistory` 的只读历史查询。
- 报警列表方法与条码、二维码属性经宿主桥接到 WPF 控件；Shape 补齐填充色、描边色、描边宽度与可见性。

**修复**

- 同一工程不同子程序里有同名集合变量时，`批量添加` 误按另一个子程序的变量推断元素类型。
- Rust 后端 `列表<>.数量 / Count / Length` 建模为 i64，导致 `整数 i = 列表.Count - 1` 编译失败。
- 生成的 `IsEnabled` / `IsVisible` 绑定只在初次赋值时同步，运行时不随依赖属性变化。
- NumericUpDown 背景色只改到外层 Grid、实际不可见；Rust 文本索引按字节偏移导致中文位置不一致。

## v0.5.1-beta.1 · 2026-12-22

预发布版，用于验证后续正式版的新能力。

- 窗体设计器视口四周灰带与放大后裁切修复；画布上限统一放宽到 4000×4000 并按内容撑够。
- AI 新增 `publish`、`batch_build`、`code_fix`、`ai_settings`、`manage_connectors`、`check_update`、`fold_all`、`layout`、`normalize_forms`、`diagnostics_pack` 等工具（工具总数 51 → 65）。
- P2P 远程窗口重做：本机回环、局域网直连、极简中继自动回退，以及逐片 256 KB 的互传文件（断点续传、SHA-256 校验、同名避让）。
- AI 面板对齐：会话累计用量落盘、排队消息持久化与编辑、上下文压缩摘要卡片、轨迹详情复制与换行。
- 技能可直接用 `/` 调用，连接器面板逐条启停，技能附带文件可读，文件与图片可拖入输入框。

## v0.5.0 · 2026-12-17

- 安装包内置卸载程序；新增二维码、Excel、PDF 导出与 4 个控件。
- 建立官方 EXE 与 Scoop 分发链路，公开软件源安装、启动与卸载测试通过。

更早的版本（v0.1.1 起）见 [Releases](https://github.com/sfgzs/ElpStudio/releases)。
