# 命名规范 v0.1（Day1 基线）

## 资产前缀

- 蓝图：`BP_`
- 组件：`CMP_`
- Widget：`WBP_`
- 数据资产：`DA_`
- 材质：`M_`
- 材质实例：`MI_`
- 纹理：`T_`
- 网格：`SM_`（静态）/ `SK_`（骨骼）
- 动画蓝图：`ABP_`
- 动画蒙太奇：`AM_`

## 关卡命名

- 灰盒：`LVL_GB_<AreaName>`
- 正式：`LVL_<AreaName>`
- 测试：`LVL_Test_<Feature>`

## 文件夹约定

- `Content/CHRYSALIS/Core`：核心框架
- `Content/CHRYSALIS/Characters`：玩家与敌人
- `Content/CHRYSALIS/Interaction`：交互系统
- `Content/CHRYSALIS/Inventory`：物品与背包
- `Content/CHRYSALIS/AI`：行为树与感知
- `Content/CHRYSALIS/Levels`：关卡
- `Content/CHRYSALIS/Narrative`：叙事事件
- `Content/CHRYSALIS/Audio`：音频
- `Content/CHRYSALIS/UI`：界面
- `Content/CHRYSALIS/Art`：材质与特效

## 变量与标识符

- 类名：`PascalCase`
- 变量名：`camelCase`
- 布尔变量：`bIs` / `bHas` 前缀
- 常量：`UPPER_SNAKE_CASE`

## 分支命名

- `feature/<short-topic>`
- `fix/<short-topic>`
- `chore/<short-topic>`
