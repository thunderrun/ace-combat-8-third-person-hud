# Changelog

## 0.2.3 - 2026-12-27

- Restore compatibility with Steam build 27524536 after the game update moved the startup and HUD code.
- Update the executable size, SHA-256, five instruction contexts, and startup completion target. Check the exact PE image size on disk and in the game process.
- Verify that all four HUD comparisons use the expected camera getter and that each patch targets the comparison immediate. Add a self-test for these checks.
- Pass installed-build verification and all 22 self-tests. A desktop shortcut launch reached shader compilation with all five changes active in memory. Visual verification of the logo skip and flight HUD remains pending.

## 0.2.2 - 2026-12-02

- Restore launcher compatibility after the Steam update to build 26581806 changed the executable and moved the startup/HUD code.
- Pin the new executable size (551,534,192 bytes) and SHA-256; relocate and revalidate all five guarded patch sites and the startup completion target (`0x07B59517`).
- Preserve the existing memory-only patch behavior, rollback, exact readback, and anti-cheat checks. Unknown builds remain refused.
- Pass supported-build verification (`--verify`) and all 21 synthetic cross-process checks (`--self-test`).
- Compare ten baseline/new code regions after relocation normalization: eight regions match identically, and the two adjacent startup widget regions match in instruction count and control flow with uniform `+0x8` vtable slot shifts (plus one `-0x20` member offset in a sibling function past `startup_transition_callee`).
- Live game launch, skipped-logo visual confirmation, and chase-view flight HUD visual verification remain pending user testing.

## 0.2.1 - 2026-11-03

- Restore launcher compatibility after the Steam update to build 26002268 changed the executable and moved the startup/HUD code.
- Pin the new executable size and SHA-256; relocate and revalidate all five guarded patch sites and the startup completion target.
- Preserve the existing memory-only patch behavior, rollback, exact readback, and anti-cheat checks. Unknown builds remain refused.
- Keep launch errors visible in the command wrappers; successful sessions close without an extra pause.
- Pass supported-build verification and all 21 synthetic cross-process checks; compare ten old/new code regions after relocation normalization.
- Record user-confirmed successful game opening from the repaired desktop shortcut and all five active patch readbacks. Fresh startup-logo and flight HUD visual checks remain pending; the game was left running.

## 0.2.0 - 2026-10-13

- Add startup notice skip through a guarded one-byte native completion branch patch, with no game-folder installation.
- Combine startup skip and the existing four third-person HUD changes in `AC8NoIntroHUD.exe`; add `--no-hud` for startup skip alone.
- Keep Ctrl+Alt+F8 limited to HUD toggling and add independent startup readback and a launch mutex.
- Expand synthetic validation to 21 checks, including executed branch behavior and feature isolation.
- Record user-confirmed skipped logos, observed title/menu startup, active patch readback, and normal exit 0. Full v0.2.0 flight HUD visual assessment remains pending.

## 0.1.1 - 2026-10-13

- Publish the four-byte third-person HUD launcher with guarded recovery and 13 synthetic checks.
- Document one observed chase-view screenshot showing the native flight instruments.
