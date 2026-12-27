# v0.2.3 for Steam build 27524536

This update fixes the `Unsupported executable size` error on **Windows x64, Steam build 27524536**. It updates the five startup and HUD locations and verifies the exact PE image size and shared camera getter. The launcher keeps all changes in memory and refuses unknown builds.

## Run the launcher

1. Close AC8 and leave Steam running. Extract `AC8NoIntroHUD-v0.2.3.zip` to a permanent writable folder.
2. Run `Launch-Intro-and-HUD.cmd` or `AC8NoIntroHUD.exe`. If you use a desktop shortcut, point it to the new `Launch-Intro-and-HUD.cmd`.
3. Keep the launcher open during offline or single-player use. **Ctrl+Alt+F8** toggles the HUD while the game has focus. `Launch-Intro-Only.cmd` selects startup skip alone.

For Steam build 26581806, use [v0.2.2](https://github.com/thunderrun/ace-combat-8-third-person-hud/releases/tag/v0.2.2).

## Verification

The launcher passed `--verify` and all **22 self-tests**. A desktop shortcut launch reached shader compilation with the startup and four HUD changes verified in memory. The game executable was unchanged on disk. The logo skip and chase-view HUD have not been visually verified on this build.

Supported `AceCombat8.exe` SHA-256 (`533,229,168` bytes) is `B44172256587EC1C297AE4984575483CF834CE06B716F1B36A64C5805E4B1634`. The separate `SHA256SUMS.txt` covers the downloadable launcher and ZIP.
