# German Long Press for Windows

A tiny AutoHotkey v2 script for German learners using an English keyboard on Windows.

It makes long-press typing feel closer to macOS:

| Press | Output |
| --- | --- |
| tap `a` | `a` |
| hold `a` | `ä` |
| hold `Shift + a` | `Ä` |
| hold `o` | `ö` |
| hold `u` | `ü` |
| hold `s` | `ß` |
| hold `1` | `!` |
| hold `2` | `@` |
| hold `3` | `#` |
| hold `4` | `$` |
| hold `5` | `%` |
| hold `6` | `^` |
| hold `7` | `&` |
| hold `8` | `*` |
| hold `9` | `(` |
| hold `0` | `)` |

## Why

Windows can type German characters, but the default workflows are awkward if you mostly use an English keyboard and occasionally study or write German.

This script keeps normal typing unchanged, while adding a simple hold gesture for common German characters and shifted number symbols.

## Input Method Compatibility

The long-press mappings only run when the active keyboard layout is English.

That means Chinese IMEs such as Sogou Pinyin should keep working normally when you switch to Chinese input. Switch back to an English keyboard layout when you want the long-press mappings.

## Install

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Download `GermanLongPress.ahk`.
3. Double-click `GermanLongPress.ahk` to start it.

## Controls

Press `Ctrl + Alt + G` to pause or resume the long-press layer.

This is useful before gaming or when an app does not like keyboard hooks.

## Startup

To run it automatically:

1. Press `Win + R`.
2. Type `shell:startup`.
3. Put a shortcut to `GermanLongPress.ahk` in that folder.

## Notes

- The default hold threshold is `0.25` seconds.
- To change it, edit the `timeout := 0.25` value in `GermanLongPress.ahk`.
- This is for Windows. macOS already has a built-in long-press accent menu.
