# UI.Metric

*Squirrel (house API) · namespace*

Style METRIC tokens for setStyle / pushStyle / getStyle.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `alignOffsetX` | `int` | constant | Signed inset from the aligned edge, in px; right with -10 sits 10px inside the right edge. |
| `alignOffsetY` | `int` | constant | Signed inset from the vertically aligned edge, the twin of alignOffsetX. |
| `alignX` | `int` | constant | 0 left, 1 centre, 2 right. |
| `alignY` | `int` | constant | 0 top, 1 middle, 2 bottom - the vertical twin of alignX for text inside its own box. |
| `alpha` | `int` | constant | Overall opacity, 0..255, applied to the whole overlay. |
| `arrowWidth` | `int` | constant | Width of a tree / collapse arrow column, i.e. |
| `bgAlpha` | `int` | constant | 0..255 over ANY themed surface fill - a window or panel body, but equally a button face, a frame background, a 9-slice or a sprite - colour and art alike. |
| `borderCaret` | `int` | constant | Px width of the text caret in an input, a multiline input and a stepper's edit field. |
| `borderCheckDash` | `int` | constant | Px thickness of the dash a tristate checkbox draws for its indeterminate state. |
| `borderFrame` | `int` | constant | Frame/input border width (falls back to borderW). |
| `borderGlyph` | `int` | constant | Px stroke of a drawn glyph - a window's close cross and hide bar. |
| `borderPopup` | `int` | constant | Popup/menu border width (falls back to borderW). |
| `borderTab` | `int` | constant | Tab border width (falls back to borderW). |
| `borderTable` | `int` | constant | Px thickness of a table's grid rules. |
| `borderTooltip` | `int` | constant | Px thickness of the tooltip box outline. |
| `borderW` | `int` | constant | Border width. |
| `borderWindow` | `int` | constant | Window/panel border width (falls back to borderW). |
| `cellPadX` | `int` | constant | Table cell horizontal padding. |
| `cellPadY` | `int` | constant | Table cell VERTICAL padding, and the padding that feeds a grown row's height. |
| `checkMarkPct` | `int` | constant | PERCENT of the box a checkbox tick or radio dot is inset by, so the mark keeps its share as the box scales. |
| `checkSize` | `int` | constant | Px side of a checkbox's box and a radio's circle. |
| `contrastThreshold` | `int` | constant | Luma (0-255) above which UI.contrastText answers with the dark ink instead of the light one. |
| `disabledAlpha` | `int` | constant | The alpha a DISABLED item draws at, 0..255 - what pushDisabled fades to. |
| `disabledFade` | `int` | constant | PERCENT a disabled colour is dimmed by. |
| `elideWidth` | `int` | constant | Px to fit text into, appending ".." when anything is dropped. |
| `fitH` | `int` | constant | IMAGES ONLY - as fitW, for the height. |
| `fitW` | `int` | constant | IMAGES ONLY - the image surface of any widget, UI.image and an image button. |
| `fontScale` | `int` | constant | PERCENT multiplier on a RESOLVED font size (100 = unscaled), ImGui's io.FontGlobalScale riding the ordinary cascade. |
| `fontSize` | `int` | constant | Pixel size text rasterises at; 0 = the font's own natural size (what pushFont's size sets). |
| `gap` | `int` | constant | Px between a CONTAINER's stacked children - window, panel, modal, scroll, collapse, canvas. |
| `gapInner` | `int` | constant | Px between an item and its OWN parts: the checkbox box and its label, the toggle knob, the bullet dot, a label/value pair, the select arrow, the tree arrow, a separator's rule and its text. |
| `grabMinSize` | `int` | constant | Minimum length of a SLIDER handle, in px. |
| `gripDotSize` | `int` | constant | Px side of one dot in a window's resize grip; the pitch is twice this and the corner inset three times. |
| `gutterPadY` | `int` | constant | Px vertical inset of the tick / icon gutter at the left of a menu row or a select option; the gutter square is the row height less twice this. |
| `headerHeight` | `int` | constant | Header row height. |
| `hoverLighten` | `int` | constant | PERCENT a hovered colour is lightened from its base, when no explicit hovered variant is set. |
| `imageFilter` | `int` | constant | How an IMAGE is sampled - UI.Filter.*, and the default UI.Filter.auto follows the player's own texture-filtering option, which is what the rest of the game draws under. |
| `indent` | `int` | constant | Px a Tree indents per level. |
| `insetX` | `int` | constant | Px a laid-out child is inset from its ROW's left edge - ImGui's Indent, read by the flow layout for a row-starting child and by a vstack's cross axis. |
| `itemWidth` | `int` | constant | ImGui's PushItemWidth, as a style token: px an item takes when it was NOT given a width of its own. |
| `labelMaxPct` | `int` | constant | PERCENT of a labelled control's box its trailing label may take before it elides. |
| `lineSpacing` | `int` | constant | PERCENT of the face's own line height for MULTI-LINE text - wrapText, textOutput, inputMultiline (100 = the face, i.e. |
| `logMaxBytes` | `int` | constant | BYTES of text a textOutput pane keeps. Past it the oldest lines are dropped on a line boundary, back to three quarters of the cap; 0 = uncapped. A byte count, not a length, so it does not scale with the resolution. |
| `maxH` | `int` | constant | LAYOUT ONLY - as maxW, for the height. |
| `maxW` | `int` | constant | LAYOUT ONLY - read by the flow and stack layouts when they size a CHILD, after its natural size, fill, grow and stretch. |
| `minH` | `int` | constant | As minW, for the height (the structural floor is Window titleBarH+48, Resizable 40). |
| `minW` | `int` | constant | Px floor on a COMPUTED width - the resize drag, an auto-size and the two container layouts. |
| `padX` | `int` | constant | Horizontal padding inside a LEAF widget - button, label, link, bullet, checkbox, toggle, select, slider, input, inputMultiline, textOutput, scroll. |
| `padY` | `int` | constant | Vertical padding inside a LEAF widget, the padX list plus labelValue, progress, separator, stepper and wrapText. |
| `partMinSize` | `int` | constant | Px floor for a small drawn part - a chevron, a tick box, a radio circle - so it never collapses on a short row. |
| `popupMaxRows` | `int` | constant | Rows an open dropdown list shows before it starts scrolling. |
| `pressDarken` | `int` | constant | PERCENT a pressed colour is darkened from its base, when no explicit active variant is set. |
| `pressOffset` | `int` | constant | VIRTUAL px a pressed button's CONTENT sinks by - the image, the label or the arrow. |
| `progressHeight` | `int` | constant | Px height of a progress bar. |
| `refHeight` | `int` | constant | Screen height the layout was authored against - the denominator of the autoscale factor (screen height / refHeight). |
| `repeatDelay` | `int` | constant | MILLISECONDS a button, stepper box or scroll arrow is held before its auto-repeat starts. |
| `repeatRate` | `int` | constant | MILLISECONDS between repeats once started. |
| `roundFrame` | `int` | constant | Frame/input corner rounding (falls back to rounding). |
| `roundGrab` | `int` | constant | Slider/scroll grab rounding (falls back to rounding). |
| `roundPopup` | `int` | constant | Popup/menu corner rounding (falls back to rounding). |
| `roundScrollbar` | `int` | constant | Scrollbar corner rounding (falls back to rounding). |
| `roundTab` | `int` | constant | Tab corner rounding (falls back to rounding). |
| `roundTooltip` | `int` | constant | Px corner radius of the tooltip box. |
| `roundWindow` | `int` | constant | Window/panel corner rounding (falls back to rounding). |
| `rounding` | `int` | constant | Corner rounding (px). |
| `rowHeight` | `int` | constant | Row height: a table's minimum row, and a radio group's option row - which is also how an imageOnly radio gets picture-sized cells. |
| `scaleMax` | `int` | constant | PERCENT ceiling on the resolution autoscale factor. |
| `scaleMin` | `int` | constant | PERCENT floor on the resolution autoscale factor. |
| `scaleSnap` | `int` | constant | PERCENT step the autoscale factor snaps to. |
| `scrollArrowStep` | `int` | constant | Px one click of a scroll bar's end button moves the content. |
| `scrollGrabMin` | `int` | constant | Px floor on a log pane's scroll grabber so it stays draggable in a very long log. |
| `scrollGrabberSize` | `int` | constant | Read by every scrollbar (scroll viewport, window/panel body, textOutput). |
| `scrollStep` | `int` | constant | Px a scrolling body moves per wheel notch. |
| `scrollbarShow` | `int` | constant | 0 auto (show when the content overflows), 1 always, 2 never. |
| `scrollbarSize` | `int` | constant | Scrollbar thickness. |
| `separatorThickness` | `int` | constant | Px of a separator rule. |
| `shadowOffsetX` | `int` | constant | Px the window drop shadow is offset right. |
| `shadowOffsetY` | `int` | constant | Px the window drop shadow is offset down. |
| `sliceBorderScale` | `int` | constant | PERCENT the CORNER and EDGE cells of a 9-slice surface are magnified by - the centre takes whatever is left, so a border thickens with its box instead of staying 1px at 4K. In a tiled band it also sets the size of each repeat. |
| `stepperButtonW` | `int` | constant | Px width of each of a stepper's two glyph boxes. |
| `tabGap` | `int` | constant | Px between tabs in the strip. |
| `tabHeight` | `int` | constant | Tab-strip height. |
| `tabPadX` | `int` | constant | Px horizontal pad either side of a tab's LABEL, which is what sets a per-title tab's width when UI.Metric.tabWidth is -1. 0 = fall back to the shared UI.Metric.padX, so a theme that says nothing measures exactly as before. |
| `tabPadY` | `int` | constant | Px vertical inset of a tab's label inside its strip. |
| `tabWidth` | `int` | constant | Fixed tab width. |
| `textOutlineWidth` | `int` | constant | Radius in px of the outline ring drawn while UI.Cap.textOutline is on: 1 a 3x3, 2 a 5x5. Clamped to 4. |
| `textSdf` | `int` | constant | 1 = draw text through the distance-field path, 0 = do not. |
| `textShadowSoftness` | `int` | constant | Percent of the centre pass's alpha the surrounding passes keep, falling off with distance: 0 a hard shadow, 100 a full halo. |
| `textShadowSpread` | `int` | constant | Radius in px of the square of shadow passes: 0 one pass, 1 a 3x3, 2 a 5x5. |
| `textShadowX` | `int` | constant | Px the text shadow is offset right. |
| `textShadowY` | `int` | constant | Px the text shadow is offset down. |
| `titleBarHeight` | `int` | constant | Px height of a window's title bar. |
| `toggleKnobPad` | `int` | constant | Px inset of a toggle's knob inside its track; the knob diameter is the track height less twice this. |
| `toggleSlide` | `int` | constant | PERCENT of the remaining distance a toggle's knob travels each frame. |
| `toggleTrackH` | `int` | constant | Px height of a toggle's track. |
| `toggleTrackW` | `int` | constant | Px width of a toggle's track. |
| `tooltipDelay` | `int` | constant | MILLISECONDS of hover before a tooltip appears; 0 = at once, and a negative value reads as 0 rather than as a delay no hover can satisfy. |
| `tooltipMaxWidth` | `int` | constant | Px a CONTENT tooltip's body is first laid out at when tooltipWrapWidth is unset. |
| `tooltipOffX` | `int` | constant | Px the tooltip box sits right of the cursor; it flips to the left when the box would run off the screen. |
| `tooltipOffY` | `int` | constant | Px the tooltip box sits below the cursor; it flips above near the bottom edge. |
| `tooltipPadX` | `int` | constant | Px between the tooltip box edge and its text, horizontally. |
| `tooltipPadY` | `int` | constant | Px between the tooltip box edge and its text, vertically. |
| `tooltipWrapWidth` | `int` | constant | Px to wrap a tooltip at, the box then sized to the result; 0 = no wrap. |
| `underlineThickness` | `int` | constant | Px thickness of a link's underline. |
| `valueMinShare` | `int` | constant | PERCENT of a label-value row the value is guaranteed before the label starts eliding. |
| `windowPadX` | `int` | constant | Horizontal padding between a CONTAINER's frame and its content - window, panel and modal only. |
| `windowPadY` | `int` | constant | Vertical padding between a container's frame and its content - window, panel and modal only. |

