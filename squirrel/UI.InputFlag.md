# UI.InputFlag

*Squirrel (house API) · namespace*

Text-field flags, read by UI.input AND UI.inputMultiline.

[← index](../README.md)

## Fields

| Name | Type | Access | Description |
| --- | --- | --- | --- |
| `charsDecimal` | `int` | constant | Accept only digits, one decimal point, and a leading + or -. |
| `charsHex` | `int` | constant | Accept only hex digits (0-9, a-f, A-F). |
| `charsNoBlank` | `int` | constant | Reject space and tab. |
| `ctrlEnterNewline` | `int` | constant | Multi-line inputMultiline only: Enter fires the submit handler and Ctrl+Enter inserts the newline - the chat-box shape. |
| `escClears` | `int` | constant | ESC empties a non-empty field; on an empty one it releases keyboard focus. |
| `password` | `int` | constant | Draw the text masked. |
| `selectAllOnFocus` | `int` | constant | Taking focus selects the whole text, so the first keystroke replaces it. |
| `upperCase` | `int` | constant | Fold typed a-z to A-Z. |

