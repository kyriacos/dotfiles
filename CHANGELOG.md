# Changelog

Apps installed or removed, and dotfile changes worth knowing about. Newest first.
Add an entry whenever the Brewfile, bootstrap or tracked settings change.

## 2026-12-22 (bootstrap keeps going)

- `bootstrap` no longer stops when App Store installs or upgrades fail (mas needs a
  password and has no terminal to ask in). It lists those apps, says to run `mas upgrade`,
  and runs the remaining steps. Any other `brew bundle` failure still stops it.

## 2026-12-22 (cleanup)

- Vorssaint window drag keys are now Ctrl+Cmd: Ctrl+Cmd+drag moves a window,
  Ctrl+Cmd+Shift+drag resizes it (Vorssaint always adds Shift for resize).
- macOS's own Ctrl+Cmd window drag (`NSWindowShouldDragOnGesture`) is off so it doesn't
  fight Vorssaint (`osx_set_defaults.sh`).
- Uninstalled AeroSpace from this Mac and moved `~/.aerospace.toml` to the Trash; dinky replaces it.
- Vorssaint window layout shortcuts and edge snapping are off, so they don't clash with dinky.
  Vorssaint's window drag stays on, so Moves is not needed.
- "When switching to an application, switch to a Space with open windows" is off
  (`osx_set_defaults.sh`), as dinky asks, so Cmd-Tab uses dinky's fast switch.

## 2026-12-22 (dinky)

- **dinky** (`cask "mikker/tap/dinky"`) replaces **AeroSpace** as the window manager.
  Its config is in `dinky/`, linked to `~/.config/dinky`.
- `bootstrap --dinky-only` installs it, links the config and starts it.
- Fixed `sh ~/.dotfiles/bootstrap`, which failed with a syntax error.

## 2026-12-22 (bootstrap)

- `export DOTFILES_SKIP_MAS=1` in `~/.zshenv.local` makes `bootstrap` skip App Store
  apps on that Mac, including `bootstrap --update`.
- Fixed the Homebrew check in `bootstrap --update`: it used a flag Homebrew removed.

## 2026-12-22 (later)

### Removed
| Removed | Was installed by | Notes |
|---|---|---|
| Shifty | cask | Night Shift menu bar toggle; no longer wanted |
| Raycast | manual install | Launcher; Alfred stays |
| LG OnScreen Control and OSCMultiMonitor | LG installer | Removed with the steps of LG's own uninstaller (`/usr/local/lmm`, `/Library/OnScreenControl`, login items). LG Screen Manager (`mas`) stays |
| warpd | manual install, `/usr/local/bin` with a system LaunchAgent | Keyboard mouse control. Unused: no config, nothing in the dotfiles. Reinstall with `brew install warpd` if missed |
| 1Piece | manual install | |
| Droppy | manual install | Notch shelf, media and per-app volume; Vorssaint notch, shelf and mixer cover it |
| BentoBox | manual install | Zone-based window manager; Vorssaint window layout and dinky cover it |

Also deleted the login items left behind by Lungo, Moves and SoundSource.

## 2026-12-22

Vorssaint now covers jobs that several single-purpose apps used to do.

### Added
- **Vorssaint** (`cask "vorssaint"`): a menu bar toolkit. `bootstrap` restores its
  settings from `dots/macos/com.vorssaint.utils.plist` at the end of a full run.
  - `bootstrap --vorssaint-only` restores the settings (restarts the app if running).
  - `bootstrap --vorssaint-export` saves this Mac's settings back to the repo, without private data.
- The Sound (volume) icon is always shown in the menu bar (`osx_set_defaults.sh`).

### Removed, and what replaces each one
| Removed | Was installed by | Replaced by (Vorssaint setting) |
|---|---|---|
| Lungo | `mas` | Keep awake (`featureAvailable.keepAwake`) |
| Amphetamine | `mas` | Keep awake (`featureAvailable.keepAwake`) |
| Magnet | `mas` | Window layout shortcuts (`windowLayoutShortcutsEnabled`) |
| Moves | cask | Window drag gesture (`windowGestureEnabled`), Control+Shift like Moves |
| Mos | cask | Smooth scrolling (`smoothScrollEnabled`) |
| Kap | cask | Screen recorder (`recorderShortcutEnabled`) |
| Hammerspoon GlobalMute spoon and `modules/mute.lua` | repo | Mic mute shortcut (`micMuteShortcutEnabled`); the spoon was already switched off |
| SoundSource, and its ARK audio driver | manual install | Volume mixer (`featureAvailable.mixer`) |

Hammerspoon `muteOnWake` stays: it mutes the speakers after sleep, which Vorssaint does not do.
