# v0.2.1 - Compatibility update for Steam build 26002268

Fix the launch refusal after the game update: v0.2.0 rejected the new executable with `Unsupported executable size.` v0.2.1 pins the new executable size and SHA-256, relocates and revalidates all five startup/HUD patch sites, and retains the existing memory-only changes, exact readback, rollback, and anti-cheat checks.

Supports Windows x64 Steam app 2288340, build **26002268** only. The supported game executable is **551,201,904 bytes**, SHA-256 `3E47FD42858D1F2B81E59D7F57394A014C0EB6AAF4C02EE3DA351B6A42936BE2`. Unknown builds remain refused; v0.2.0 remains available for the previous build 25201480.

Close AC8, leave Steam running, extract the ZIP, and run `AC8NoIntroHUD.exe` or `Launch-Intro-and-HUD.cmd` from the extracted folder. Keep the launcher open until the game exits. Use offline campaign/single-player. `--no-hud` selects startup skip alone; Ctrl+Alt+F8 toggles only the HUD while the game is foreground.

The `.cmd` launchers pause only on failure so launch errors remain visible. Desktop shortcuts can target `Launch-Intro-and-HUD.cmd` for this behavior.

Validation: supported-build verification and all 21 synthetic cross-process checks passed. An independent comparison matched ten old/new code regions after relocation normalization. The user confirmed the game opened successfully from the repaired desktop shortcut, with all five patch readbacks active. The game was left running; normal exit, freshly observed skipped logos, and flight HUD behavior were not verified in this session. Historical v0.2.0 startup and v0.1.1 screenshot evidence remain documented separately.

No game files are edited on disk, and the launcher does not write saves or input bindings. No PAK, DLL, or UE4SS installation is required.
