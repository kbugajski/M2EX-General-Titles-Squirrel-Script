# MoveDigest

*Squirrel (house API) · type*

Everything worth reaching inside a character's movement range, in one snapshot: the settlements, forts, resources, characters and armies the flood can get to or get NEXT to, plus the reachable tiles themselves.

The only thing on Character that is a SNAPSHOT rather than a live view. Nothing keeps it in step with the map - build it, use it, drop it inside the same turn. Every list is a plain array sorted by `moveCost`, cheapest first, so `sort` re-orders it by anything else: `d.armies.sort(@(a, b) b.strength <=> a.strength)`.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `armies` | `MoveDigestArmy[]` | read-only | The stacks those characters COMMAND. A garrison sitting inside a settlement is not here; it is that settlement row's `strength`. |
| `character` | `Character?` | read-only | The character this was built for. |
| `characters` | `MoveDigestCharacter[]` | read-only | Characters in range, this one excluded. |
| `extents` | `MovementExtents?` | read-only | The flood itself, for per-tile questions the lists do not answer. ⚠ a live view, not part of the snapshot - reading it re-asks the pathfinder. |
| `forts` | `MoveDigestFort[]` | read-only | Forts in range. |
| `movePoints` | `float` | read-only | The pool the costs were charged against - the character's own points plus its army's. |
| `resources` | `MoveDigestResource[]` | read-only | Map resources whose OWN tile is reachable - a resource is worked by standing on it, so there is no next-to fallback here. |
| `searchType` | `int` | read-only | The zone-of-control rules the flood was run under, as asked for. |
| `settlements` | `MoveDigestSettlement[]` | read-only | Settlements in range. |
| `tiles` | `MoveDigestTile[]` | read-only | Every tile reachable within `turns`, the character's own excluded. This is the long one - a few turns of cavalry is thousands of entries. |
| `turns` | `int` | read-only | The turn budget, as asked for. Every list is filtered to it, `tiles` included. |
| `x` | `int` | read-only | Where that character was standing. |
| `y` | `int` | read-only | Where that character was standing. |

