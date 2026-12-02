# v0.2.2 - Compatibility update for Steam build 26581806

Fix the launch refusal after the game update: v0.2.1 rejected the new executable with `Unsupported executable size; a game update may require a newer launcher. No process memory was changed.` v0.2.2 pins the new executable size and SHA-256, relocates and revalidates all five startup/HUD patch sites, and retains the existing memory-only changes, exact readback, rollback, and anti-cheat checks.

Supports Windows x64 Steam app 2288340, build **26581806** only. The supported game executable is **551,534,192 bytes**, SHA-256 `388CF1CD0E9EF5C4ED3D447451C3E203DC3BF93AABB93E23948C1D5DF0AE608F`. Unknown builds remain refused; v0.2.1 (build 26002268) and v0.2.0 (build 25201480) remain available for earlier builds.

Close AC8, leave Steam running, extract the ZIP, and run `AC8NoIntroHUD.exe` or `Launch-Intro-and-HUD.cmd` from the extracted folder. Keep the launcher open until the game exits. Use offline campaign/single-player. `--no-hud` selects startup skip alone; Ctrl+Alt+F8 toggles only the HUD while the game is foreground.

The `.cmd` launchers pause only on failure so launch errors remain visible. Desktop shortcuts can target `Launch-Intro-and-HUD.cmd` for this behavior.

Validation: supported-build verification (`--verify`) and all 21 synthetic cross-process checks (`--self-test`) passed. A 10-region baseline/new disassembly comparison matched eight regions identically after relocation normalization (all four HUD routines, camera getter, tape flight validity, startup neighborhood, and startup completion); the remaining two regions (`startup_progress` and the `startup_transition_callee` window) matched in instruction count and control flow with uniform `+0x8` vtable slot shifts (and one `-0x20` member offset in an adjacent sibling function past `startup_transition_callee`). Live game launch, skipped logos, and flight HUD visual behavior have not been verified in-game yet for v0.2.2; historical v0.2.1, v0.2.0, and v0.1.1 evidence remain documented separately.

No game files are edited on disk, and the launcher does not write saves or input bindings. No PAK, DLL, or UE4SS installation is required.
