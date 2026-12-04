# Enum.ProductionBias

*Squirrel (house API) · namespace*

A hint the campaign AI's global production controller pushes onto a settlement, biasing what it builds and recruits.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `abandon` | `int` | constant | Likely to be lost; do not invest. |
| `assassins` | `int` | constant | Recruit assassins. |
| `buildStrengthLimit` | `int` | constant | Do not build units weaker than this threshold. |
| `conflict` | `int` | constant | Likely to be attacked soon. |
| `diplomats` | `int` | constant | Recruit diplomats. |
| `frontier` | `int` | constant | A frontier province, but not under immediate threat. |
| `frontline` | `int` | constant | On the front line and in the fighting. |
| `increaseGarrison` | `int` | constant | Garrison is too small - build troops. |
| `merchants` | `int` | constant | Recruit merchants. |
| `priests` | `int` | constant | Recruit priests. |
| `qualityUnits` | `int` | constant | Favour tough units over cost-efficient ones. |
| `ships` | `int` | constant | Build ships. |
| `spies` | `int` | constant | Recruit spies. |
| `tax` | `int` | constant | Large population, poor connectivity - build for tax. |
| `trade` | `int` | constant | Well connected - build for trade. |

