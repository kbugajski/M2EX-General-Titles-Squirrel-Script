# Enum.MissionSuccessLevel

*Squirrel (house API) · namespace*

The values behind `eventTrigger.missionSuccessLevel`. The EOP skin turns these into strings; the Squirrel payload keeps the integer, so this is how a Squirrel handler names one.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `highlySuccessful` | `int` | constant | The mission was highly successful. |
| `notSuccessful` | `int` | constant | The mission failed. |
| `partlySuccessful` | `int` | constant | The mission was partly successful. |
| `slightlySuccessful` | `int` | constant | The mission was slightly successful. |

