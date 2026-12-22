# Changelog

Apps installed or removed, and dotfile changes worth knowing about. Newest first.
Add an entry whenever the Brewfile, bootstrap or tracked settings change.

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
