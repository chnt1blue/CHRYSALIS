# Project CHRYSALIS — UE5 技术架构 v0.1

> 引擎建议：`UE 5.4+`（团队版本统一，避免中途跨版本）  
> 技术策略：核心框架 C++，高迭代逻辑 Blueprint

## 1) 项目结构约定

```text
Content/
  CHRYSALIS/
    Core/          # GameMode, PlayerController, Interfaces
    Characters/    # Player, Enemies, AnimBP
    Interaction/   # 可交互对象、提示组件
    Inventory/     # 物品定义、背包 UI、拾取逻辑
    AI/            # BT, BB, EQS, 感知配置
    Levels/        # Graybox 与正式关卡
    Narrative/     # 日志、广播、事件触发
    Audio/         # MetaSounds、Bus、Snapshots
    UI/            # HUD、菜单、背包、地图
    Art/           # 材质、后处理、特效
Source/
  Chrysalis/
  ChrysalisEditor/
Config/
```

## 2) 核心子系统设计

### 2.1 交互系统

- `IInteractable` 接口统一可交互行为（`CanInteract/Interact`）
- 玩家端仅负责射线检测与交互请求
- 交互提示与交互执行解耦，避免 UI 依赖玩法对象

### 2.2 物品与背包

- 物品定义：`PrimaryDataAsset`（ID、类型、堆叠、描述、图标）
- 掉落对象：场景 Actor 仅保留数据引用与数量
- 背包数据：独立组件 + 事件广播驱动 UI

### 2.3 存档系统

- `USaveGame` 存储：玩家状态、背包、关卡状态、剧情标记
- 存档点触发保存，避免任意时刻保存破坏节奏
- 版本字段：为后续字段升级保留兼容路径

### 2.4 叙事触发系统

- 日志/广播/事件使用统一 `NarrativeEvent` 数据结构
- 通过 `GameplayTag` 控制触发条件与互斥关系
- 支持一次性触发与可重复触发两种模式

## 3) AI 技术方案

- 感知层：`AI Perception`（视觉 + 听觉）
- 决策层：`Behavior Tree + Blackboard`
- 查询层：`EQS`（巡逻点、掩体点、搜寻点）
- 调参规范：所有关键参数数据化，不写死在蓝图图表

## 4) 相机与表现

- 基础相机：固定机位体积触发（房间/走廊）
- 战斗相机：过肩镜头，按敌人距离调 FOV 与偏移
- 过渡策略：插值切换 + 最短镜头锁定时间，避免抖动
- 特效层：后处理材质处理认知污染（轻度色偏/噪点/拖影）

## 5) 音频架构

- 使用 `MetaSounds` 构建可参数化环境层
- 音频总线分组：`Ambience` / `Threat` / `UI` / `Narrative`
- 事件驱动：遭遇敌人时自动抬升 `Threat`，离战逐步回落
- 日志朗读与广播分轨，便于后期本地化替换

## 6) 性能预算（首版建议）

- 目标：1080p / 60 FPS（中端 PC）
- Draw Calls：单视角目标 < 2000
- 动态灯：同屏关键动态光源控制在 4 以内
- 纹理：主环境优先 2K，关键特写可 4K（严格限量）
- VFX：恐怖表现优先“少而精”，避免屏幕常驻粒子

## 7) 工程规范

### 7.1 命名规范（示例）

- 蓝图：`BP_` 前缀
- 组件：`CMP_` 前缀
- 数据资产：`DA_` 前缀
- 材质实例：`MI_` 前缀
- Widget：`WBP_` 前缀

### 7.2 版本管理

- 建议 `Git + LFS`，LFS 跟踪：`*.uasset`、`*.umap`、二进制源文件
- 分支策略：`main`（稳定）+ `dev`（集成）+ `feature/*`
- 合并前必须通过：可打开工程、关键场景可运行、无编译错误

### 7.3 配置与文档

- `README.md`：启动方式、UE 版本、依赖说明
- `docs/`：设计文档与里程碑
- `Config/DefaultGame.ini`：项目标识、默认地图、打包设置

## 8) 最小可行技术里程碑（MVP）

1. 可控角色 + 相机切换 + 交互拾取
2. 敌人巡逻与追击 + 基础战斗
3. 背包系统 + 存档点
4. 一条 10–15 分钟关卡可完整跑通

## 9) 后续可扩展方向

- 动画层扩展：受伤分层、肢体破坏反馈
- 叙事层扩展：多结局条件、二周目变量继承
- 平台层扩展：Steam 成就、云存档、手柄震动分级
