# Enum.RansomType

*Squirrel (house API) · namespace*

The values behind `eventTrigger.ransomType`. The EOP skin turns these into strings; the Squirrel payload keeps the integer, so this is how a Squirrel handler names one.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `cannotPayRansom` | `int` | constant | The captor's offer could not be paid. |
| `execute` | `int` | constant | The prisoners were executed. |
| `ransom` | `int` | constant | The prisoners were ransomed. |
| `release` | `int` | constant | The prisoners were released. |

