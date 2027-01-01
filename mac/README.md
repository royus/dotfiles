# macOS Setup Notes

## System

- Update macOS
- Turn off screen when lid is closed

## Install

- `git`, `brew`
- `karabiner` (Karabiner-Elements)
- `vim`
- `mactex`, `lua`, `aspell`, `ctags`

## Shell

Same bash setup as Linux / WSL (linked by `install.sh`). Make it the login shell:

```sh
chsh -s /bin/bash
```

## System Preferences

### Keyboard / Input

- Use Windows-like shortcuts
- Disable live conversion
- Disable predictive candidates (推測候補表示): with them on, Backspace after undoing a conversion commits the remaining text
- Auto-switch input source per document
- Half-width space: no such setting in the built-in IME; see the Karabiner rule below

### Accessibility

- Trackpad → enable drag without lock

## App configs (manual import)

`install.sh` does not link macOS GUI app configs. Import them manually.

### Karabiner-Elements

`mac/.karabiner_macbook.json` — full profile for the MacBook built-in keyboard
(JIS, used with the US/ABC layout). Either import via the Karabiner-Elements UI,
or copy to `~/.config/karabiner/karabiner.json`.

The remaps match `windows/ahk/special.ahk` by physical position:

| Physical key (JIS) | Output | AHK counterpart |
|---|---|---|
| `@` (right of `P`) | Backspace | `[::Backspace` |
| `[` | `[` | `]::[` |
| `]` | `]` | `\::]` |
| `_` (left of right Shift) | right Shift | `sc073::RShift` |
| `¥` | `\` | `sc07d::\` |
| `かな` (right of Space) | Return | `sc079::Enter` (`変換`) |
| right `⌘` | `かな` | `sc070` (`カタカナ/ひらがな`) |
| right Shift | `` ` `` / `~` | none (JIS Macs have no `半角/全角` key) |

`return` and `delete` keep their own functions.

### BetterTouchTool

Import `mac/.btt.json` from BetterTouchTool → Preferences → Manage Presets.

### Eucalyn layout (built-in keyboard only)

See the layout diagrams in the top-level
[README](../README.md#eucalyn-layout-reference).

Copy `mac/.karabiner_eucalyn_macbook.json` to
`~/.config/karabiner/assets/complex_modifications/`, then enable each rule via
Karabiner-Elements → Preferences → Complex modifications → Add rule.

The rules apply only to the MacBook built-in keyboard (external keyboards keep
their hardware layout).

- `japanese_eisuu` / `japanese_kana` (with the profile above, `japanese_kana` is
  the physical right `⌘`):
  - tap → IME toggle (英数 / かな)
  - tap while composing → half-width alphanumeric / katakana (sent as F10 / F7,
    like the Windows IME setup); a second tap of the same key → 英数 / かな;
    Backspace right after → back to hiragana (sent as F6) instead of deleting
  - hold → arrow layer
- Half-width space: in Japanese input with nothing being composed, Space is
  sent as `英数`, Space, `かな`. (`Shift`+Space is not enough: the IME picks the
  width from the preceding character and `Shift` only reverses that choice.)
  Karabiner cannot see the IME state, so the `ime_composing` variable guesses it:
  0 none, 1 typing, 2 / 3 converted by `英数` / `かな`, 4 converting by Space.
  From 1, Space is sent as `Shift`+Space, which converts while typing and is
  usually half-width if the text was in fact deleted. A full-width space can
  still appear after committing with a click; Return resets the state in every
  input mode. Keep this rule above the key remap.
