# difficulty

*Squirrel (house API) · namespace*

What the campaign difficulty currently does. ⚠ DERIVED, not stored: AI_CHEAT_MANAGER recomputes the whole block from the difficulty level at the start of every faction's turn, so every setter here refuses and says so. Read it to find out what the AI is getting; change it by changing the difficulty.

[← index](../README.md)

## Functions

### aiHireMercenaries

```
difficulty.aiHireMercenaries() -> bool
```

Whether the AI is allowed to hire mercenaries at the current difficulty.

**Returns** `bool` — The current value.

### brigandChanceAi

```
difficulty.brigandChanceAi() -> float
```

Multiplier on brigand spawn frequency in AI territory.

**Returns** `float` — The current value.

### brigandChancePlayer

```
difficulty.brigandChancePlayer() -> float
```

Multiplier on brigand spawn frequency in the human player's territory.

**Returns** `float` — The current value.

### brigandControllerTargetSettlements

```
difficulty.brigandControllerTargetSettlements() -> bool
```

Whether brigand stacks are allowed to attack the human player's settlements.

**Returns** `bool` — The current value.

### dontAttackAiDefenders

```
difficulty.dontAttackAiDefenders() -> bool
```

The original game's veto on the AI attacking another AI's defended settlement. No longer used - difficulty biases what the AI wants rather than vetoing its decisions.

**Returns** `bool` — The current value.

### experienceBonusAi

```
difficulty.experienceBonusAi() -> int
```

Flat experience bonus on units the AI recruits.

**Returns** `int` — The current value.

### farmingIncomeModifierPlayer

```
difficulty.farmingIncomeModifierPlayer() -> float
```

Multiplier on the HUMAN player's farming income. Always 1.0, for the same reason.

**Returns** `float` — The current value.

### forceNavalInvasions

```
difficulty.forceNavalInvasions() -> bool
```

The original game's forced naval invasion. No longer used - difficulty biases what the AI wants rather than forcing its decisions.

**Returns** `bool` — The current value.

### incomeBonusAi

```
difficulty.incomeBonusAi() -> int
```

Flat per-turn money the AI is handed.

**Returns** `int` — The current value.

### incomeModifierAi

```
difficulty.incomeModifierAi() -> float
```

Multiplier on AI income at the current difficulty.

**Returns** `float` — The current value.

### maxPlayerPeaceTurns

```
difficulty.maxPlayerPeaceTurns() -> int
```

The original game's "force the AI to declare war after N turns of peace with the player". No longer used: difficulty biases what the AI wants, it never overrides what it is allowed to decide.

**Returns** `int` — The current value.

### orderFromGrowth

```
difficulty.orderFromGrowth() -> int
```

The original game's public-order penalty scaled off settlement growth. No longer used - growth feeds order through the settlement's own model and difficulty does not touch it.

**Returns** `int` — The current value.

### playerRegionValueModifier

```
difficulty.playerRegionValueModifier() -> float
```

How much more the AI values a region the human player owns when it picks targets.

**Returns** `float` — The current value.

### popGrowthBonusAi

```
difficulty.popGrowthBonusAi() -> int
```

Flat population-growth bonus the AI gets.

**Returns** `int` — The current value.

### publicOrderBonusAi

```
difficulty.publicOrderBonusAi() -> int
```

Flat public-order bonus the AI gets.

**Returns** `int` — The current value.

### setAiHireMercenaries

```
difficulty.setAiHireMercenaries(value: bool) -> bool
```

Whether the AI is allowed to hire mercenaries at the current difficulty.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `bool` | New value. |

**Returns** `bool` — True when the write happened.

### setBrigandChanceAi

```
difficulty.setBrigandChanceAi(value: float) -> bool
```

Multiplier on brigand spawn frequency in AI territory.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### setBrigandChancePlayer

```
difficulty.setBrigandChancePlayer(value: float) -> bool
```

Multiplier on brigand spawn frequency in the human player's territory.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### setBrigandControllerTargetSettlements

```
difficulty.setBrigandControllerTargetSettlements(value: bool) -> bool
```

Whether brigand stacks are allowed to attack the human player's settlements.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `bool` | New value. |

**Returns** `bool` — True when the write happened.

### setDontAttackAiDefenders

```
difficulty.setDontAttackAiDefenders(value: bool) -> bool
```

The original game's veto on the AI attacking another AI's defended settlement. No longer used - difficulty biases what the AI wants rather than vetoing its decisions.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `bool` | New value. |

**Returns** `bool` — True when the write happened.

### setExperienceBonusAi

```
difficulty.setExperienceBonusAi(value: int) -> bool
```

Flat experience bonus on units the AI recruits.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setFarmingIncomeModifierPlayer

```
difficulty.setFarmingIncomeModifierPlayer(value: float) -> bool
```

Multiplier on the HUMAN player's farming income. Always 1.0, for the same reason.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### setForceNavalInvasions

```
difficulty.setForceNavalInvasions(value: bool) -> bool
```

The original game's forced naval invasion. No longer used - difficulty biases what the AI wants rather than forcing its decisions.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `bool` | New value. |

**Returns** `bool` — True when the write happened.

### setIncomeBonusAi

```
difficulty.setIncomeBonusAi(value: int) -> bool
```

Flat per-turn money the AI is handed.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setIncomeModifierAi

```
difficulty.setIncomeModifierAi(value: float) -> bool
```

Multiplier on AI income at the current difficulty.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### setMaxPlayerPeaceTurns

```
difficulty.setMaxPlayerPeaceTurns(value: int) -> bool
```

The original game's "force the AI to declare war after N turns of peace with the player". No longer used: difficulty biases what the AI wants, it never overrides what it is allowed to decide.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setOrderFromGrowth

```
difficulty.setOrderFromGrowth(value: int) -> bool
```

The original game's public-order penalty scaled off settlement growth. No longer used - growth feeds order through the settlement's own model and difficulty does not touch it.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setPlayerRegionValueModifier

```
difficulty.setPlayerRegionValueModifier(value: float) -> bool
```

How much more the AI values a region the human player owns when it picks targets.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### setPopGrowthBonusAi

```
difficulty.setPopGrowthBonusAi(value: int) -> bool
```

Flat population-growth bonus the AI gets.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setPublicOrderBonusAi

```
difficulty.setPublicOrderBonusAi(value: int) -> bool
```

Flat public-order bonus the AI gets.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `int` | New value. |

**Returns** `bool` — True when the write happened.

### setTaxIncomeModifierPlayer

```
difficulty.setTaxIncomeModifierPlayer(value: float) -> bool
```

Multiplier on the HUMAN player's tax income. Always 1.0: difficulty never alters the player's own economy.

| Parameter | Type | Description |
| --- | --- | --- |
| `value` | `float` | New value. |

**Returns** `bool` — True when the write happened.

### taxIncomeModifierPlayer

```
difficulty.taxIncomeModifierPlayer() -> float
```

Multiplier on the HUMAN player's tax income. Always 1.0: difficulty never alters the player's own economy.

**Returns** `float` — The current value.

