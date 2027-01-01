# 第 10 题：敌人 AI 状态机（10_enemy_fsm）

> 期：`01` ｜ 出题范围：`questions/L3-system-architecture.md` ｜ [返回题目索引](../../index.md)

**场景**：一只红色敌人在两堵「隐形墙」之间来回巡逻。玩家进入它的视野（半径 210）就追；追到身边（70 像素）就进入攻击状态，每 0.9 秒打你 1 点血；玩家跑出视野就回去巡逻。

**工程**：`questions/01/10_enemy_fsm/`　**难度**：★★★★☆

## 做成什么样

1. 启动后敌人在 180~520 之间来回走，控制台打印 `[Enemy] 巡逻`。
2. 玩家靠近到视野内：打印 `[Enemy] 追击`，敌人朝玩家跑（速度明显比巡逻快）。
3. 贴到身边：打印 `[Enemy] 攻击`，站着不动，你 HP 每隔约 1 秒 -1（HUD 变）。
4. 你跑远（超出视野）：敌人回到巡逻，不再掉血。
5. 反复进出视野不会报错、不会出现「两个状态同时跑」。

## 知识点

节点式状态机（基类 + 子节点）、`class_name` 继承、多态、`Area2D` 做视野、状态之间共享 `enemy` 引用、`exit()`/`enter()` 的职责。

## 工程结构

```
Enemy (CharacterBody2D)        enemy.gd    只提供能力：can_see() / flash() / attack_range
├─ Vision (Area2D)             视野圈
└─ StateMachine (Node)         enemy_machine.gd   ← 你要写
   ├─ Patrol                   patrol_state.gd    已实现（范例）
   ├─ Chase                    chase_state.gd     ← 你要写移动
   └─ Attack                   attack_state.gd    已实现
```

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V10-1 | `enemy_machine.gd` `_ready` | 收集 `EnemyState` 子节点进 `states`、给每个设 `enemy`/`machine`、`initial_state` 进场 |
| V10-2 | `change_state` | 查表 → 空/重复直接返回 → `exit()` → 换 → `enter(prev)` |
| V10-3 | `chase_state.gd` `update` | 朝玩家方向 `velocity` + `move_and_slide()` |

## 容易踩的坑

- `Vision` 的 `Area2D` 只监测 `body`：玩家必须是物理体（本题是 `CharacterBody2D`），否则 `body_entered` 不触发。
- `exit()` 里没清 `velocity`：切到攻击状态后敌人还会滑一段。
- 状态里用 `get_node("../../Player")`：场景一改就崩；本题用 `get_first_node_in_group("player")`。
- `change_state` 里不判「同一个状态」：巡逻 `update` 每帧都调一次，控制台刷屏。
- 三个状态的 `update` 都会跑：只有 `current` 该跑，别在 `_physics_process` 里遍历所有状态。

**参考**：`godot-demo-projects/2d/finite_state_machine`（官方写法）、`EeroLai/abyssal-walker`（动作 RPG 敌人）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 启动输出 `[Enemy] 巡逻`，敌人在左侧 180~520 之间来回走 |
| 2 | 走进视野（约 210 像素）：输出 `[Enemy] 追击`，敌人明显加速朝你冲 |
| 3 | 贴到身边（约 70 像素）：输出 `[Enemy] 攻击`，敌人停下，你的 HP 每秒 -1 |
| 4 | 跑出视野：输出回 `[Enemy] 巡逻`，HP 不再下降 |
| 5 | 反复进出视野 10 次：不刷屏、不报错、不会两个状态同时生效 |
