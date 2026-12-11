# UI.Filter

*Squirrel (house API) · namespace*

How an image is sampled, for UI.Metric.imageFilter.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `auto` | `int` | constant | Follow the player's texture-filtering option. |
| `linear` | `int` | constant | Bilinear, no mips. |
| `point` | `int` | constant | Nearest texel - crisp pixel art, no blur at any size. |
| `trilinear` | `int` | constant | Bilinear plus mip blending - the one that stops an image shimmering when it is drawn smaller than its source. |

