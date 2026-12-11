# UI.TreeFlag

*Squirrel (house API) · namespace*

Tree AND collapse config flags - the two are the same header row wearing different geometry.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `bullet` | `int` | constant | Draw a bullet in the arrow column instead of the +/- glyph. |
| `closable` | `int` | constant | COLLAPSE only: a close (X) box on the header. |
| `framed` | `int` | constant | Draw the header bar the way a collapse does - Surface.header and its padding - while keeping the tree's indented body. |
| `leaf` | `int` | constant | No arrow and never collapses - a plain row in the hierarchy. |
| `openOnArrow` | `int` | constant | Only the arrow column toggles the node; a click on the label fires treeClick and leaves it open or closed as it was. |
| `spanLabelWidth` | `int` | constant | Narrow the clickable row to arrow + label. |

