# Unofficial SingBox Windows Bare-Metal Runner

用于在 Windows 上“裸核运行” sing-box，通过桌面快捷方式一键启动/停止。核心思路：
用 VBS 创建快捷方式入口，点击后检测进程状态并按 `config.json` 启动 sing-box。

项目主页（原作者）：[SagerNet/sing-box](https://github.com/SagerNet/sing-box)

## 非官方声明
- 本项目为个人脚本，仅用于辅助本地启动/停止 sing-box，**非官方**且与上游项目**无任何隶属或授权关系**。
- 本仓库**不包含** sing-box 二进制文件或源码，使用者需自行从上游获取。
- “sing-box” 为上游项目名称，此处仅用于说明兼容对象，不代表任何官方背书或关联。

## 特性
- 桌面快捷方式一键启动/停止，无控制台弹窗。
- 进程检测基于 WMI，避免重复启动。
- 启动参数集中在脚本顶部，便于维护与迁移。

## 目录结构
- `sing-box-run.vbs`：启动/停止脚本（检测进程 + 执行 `sing-box.exe run -c config.json`）。
- `sing-box.exe`：主程序。
- `config.json`：你的配置文件。
- `1.ico`：可选图标。

## 运行要求
- Windows 10/11。
- 必须以管理员身份运行快捷方式（用于稳定运行与进程控制）。

## 快速开始
1. 确保目录内包含：`sing-box.exe`、`config.json`、`sing-box-run.vbs`。
2. 打开 `sing-box-run.vbs`，修改 `SINGBOX_DIR` 为你的实际路径。
3. 创建桌面快捷方式并设置“以管理员身份运行”（见下文）。
4. 双击快捷方式，根据提示启动或停止 sing-box。

## 使用前准备
1. 确保以上文件在同一目录（示例：`E:\Program Files\sing-box`）。
2. 打开 `sing-box-run.vbs`，确认路径常量正确无误：
   - `SINGBOX_DIR` 指向 sing-box 所在目录
   - `SINGBOX_EXE` 默认 `sing-box.exe`
   - `SINGBOX_ARGS` 默认 ` run -c config.json`

## 创建桌面快捷方式
1. 右键桌面 → 新建 → 快捷方式。
2. “键入对象的位置”填写（按实际路径改）：
   ```
   wscript.exe "E:\Program Files\sing-box\sing-box-run.vbs"
   ```
3. 完成后可重命名为 `sing-box`。

## 图标与管理员权限（必须）
1. 右键快捷方式 → 属性 → 更改图标，选择 `1.ico`。
2. 右键快捷方式 → 属性 → 快捷方式 → 高级 → 勾选“以管理员身份运行”（必须）。

## 运行逻辑
- 若检测到 `sing-box.exe` 正在运行，会提示是否停止。
- 若未运行，会提示是否启动。
- 启动命令等价于：
  ```
  cd /d "<SINGBOX_DIR>" && sing-box.exe run -c config.json
  ```
  运行过程中不会弹出黑色控制台窗口。

## 调试建议
- 需要查看详细日志时，可在终端手动执行上述命令，观察输出。
- 如果配置文件不在默认位置，请在 `SINGBOX_ARGS` 中改为绝对路径。

## 常见问题
- **路径不一致**：脚本里的 `SINGBOX_DIR` 必须与实际安装路径一致。
- **权限不足**：必须勾选“以管理员身份运行”。
- **进程检测失败**：系统 WMI 异常时会默认当作未运行。

## 许可与致谢
- 本仓库仅包含本地启动脚本，不替代或修改上游 sing-box 的许可。
- 上游 sing-box 许可为 GPL-3.0-or-later，并附带名称使用限制，详见 `LICENSE.SING-BOX`。
- 本仓库脚本采用 MIT License，详见 `LICENSE`。
- 如需分发或捆绑 sing-box 二进制/源码，请自行遵守 GPL-3.0-or-later 的再分发要求，并避免使用名称或暗示官方关联。
