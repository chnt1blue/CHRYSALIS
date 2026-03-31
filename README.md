# Project CHRYSALIS

原创 3D 心理生存恐怖项目（精神续作方向，非任何现有 IP 的重制）。

## 当前状态

- Day1 工程基线已创建（项目骨架、文档、Git/LFS 配置文件）
- 由于当前环境未检测到 Git 与 Unreal Engine 可执行文件，自动初始化命令未在本机执行

## 目录结构

```text
.
├─ Chrysalis.uproject
├─ Config/
├─ Content/
│  └─ CHRYSALIS/
├─ docs/
├─ Source/
└─ scripts/
```

## 环境要求

- Unreal Engine: `5.4.x`（团队统一版本）
- Git: `2.40+`
- Git LFS: `3.x`

## 本地启动（工具安装后）

1. 安装 Git 与 Git LFS，并确保 `git` 在 PATH
2. 安装 UE 5.4
3. 在项目根目录执行：

   ```powershell
   .\scripts\day1_setup.ps1
   ```

4. 双击 `Chrysalis.uproject` 打开工程

## 分支建议

- `main`: 稳定主线
- `dev`: 日常集成
- `feature/*`: 功能分支

## 说明

- IP 与创作边界请参考：`docs/ip_safety_checklist.md`
- 技术架构请参考：`docs/ue5_tech_architecture.md`
