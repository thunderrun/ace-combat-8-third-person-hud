# Validation and testing scope

## Version 0.2.3, 27 December 2026

Steam build **27524536** changed the executable to 533,229,168 bytes, SHA-256 `B44172256587EC1C297AE4984575483CF834CE06B716F1B36A64C5805E4B1634`. Running v0.2.2 with `--verify` reproduced the executable size rejection before game startup.

The v0.2.3 executable passed `--verify` on the installed game. Each previous 48-byte context had one match in the main code section after accounting for relative call displacements. Disassembly confirmed that all four HUD checks call the same getter and that the startup branch lands on the state 3 transition before common cleanup. [Patch details](PATCHES.md) list the new addresses. Runtime checks use exact bytes.

All **22 self-tests** passed, including the new check of the camera getter and comparison offsets. A separate test build with the expected getter address deliberately off by one failed both `--verify` and `--self-test` at the first HUD check. The distributed executable uses the verified address.

The desktop shortcut launched the game to the shader compilation screen. The launcher read back the startup patch and four HUD patches as active. The game executable's SHA-256 was unchanged after launch. This check did not establish that logos were skipped or that the title screen, flight instruments, HUD hotkey, transitions, and normal exit worked in-game.

The tested launcher SHA-256 is `D2B9EED7842937EFBCB28101760F21649FCE3FD5368F369CD44C8E39846FE462`. See [PUBLICATION-CHECKS.json](PUBLICATION-CHECKS.json) for the individual tests and hashes.

## Historical version 0.2.2, 2 December 2026

The installed game updated from Steam build 26002268 to 26581806 on 1 December 2026. v0.2.1 refused the changed executable with `Unsupported executable size; a game update may require a newer launcher. No process memory was changed.` before creating a game process.

v0.2.2 passed the new executable's full SHA-256, size, Steam build, AMD64 PE layout, startup comparison/branch target, and all five instruction-context checks (`--verify`). The supported executable is 551,534,192 bytes with SHA-256 `388CF1CD0E9EF5C4ED3D447451C3E203DC3BF93AABB93E23948C1D5DF0AE608F`. The five guarded sites were relocated and checked against the installed executable; only relative `CALL` displacements changed inside the guards, and the replacement byte values are unchanged. In a 10-region disassembly comparison against the baseline build (25201480) after relocation normalization, eight regions matched identically (`camera_getter`, `pitch_routine`, `tape_routine`, `compass_routine`, `persistent_update`, `tape_flight_validity`, `startup_neighborhood`, and `startup_completion`), while `startup_progress` and the `startup_transition_callee` window matched in instruction count and control flow (zero internal branch target differences) with uniform `+0x8` vtable slot shifts (and one `-0x20` member offset in an adjacent sibling function past `startup_transition_callee`).

All **21 synthetic cross-process checks passed** (`--self-test`), including camera-gate acceptance, executed startup branch behavior, guarded writes and readback, rollback, page protections, foreign-byte preservation, and HUD toggling that preserves startup skip. These checks use a synthetic child and do not establish live game startup or visual behavior.

Live game launch, skipped-logo visual observation, flight HUD visibility/motion/alignment, camera cycling, mission transitions, and normal game exit were not tested during the v0.2.2 update session and remain pending user runtime testing. Historical results below apply only to their named launcher and game builds.

The tested v0.2.2 launcher SHA-256 is:

```text
765982835CCBC9A03A5783D8F1C259D706D80A7492D5374A636C377EF78EAADC
```

Sanitized current checks are recorded in [PUBLICATION-CHECKS.json](PUBLICATION-CHECKS.json).

## Historical version 0.2.1, 3 November 2026

The installed game updated from Steam build 25201480 to 26002268. v0.2.0 refused the changed executable with `Unsupported executable size.` before creating a game process.

v0.2.1 passed the new executable's full SHA-256, size, Steam build, AMD64 PE layout, startup comparison/branch target, and all five instruction-context checks. The supported executable is 551,201,904 bytes with SHA-256 `3E47FD42858D1F2B81E59D7F57394A014C0EB6AAF4C02EE3DA351B6A42936BE2`. The five guarded sites were relocated and checked against the installed executable; the replacement byte values are unchanged. An independent comparison matched ten old/new code regions after relocation normalization, including the four HUD routines, camera getter and validity checks, and startup completion/transition code.

All **21 synthetic cross-process checks passed**, including camera-gate acceptance, executed startup branch behavior, guarded writes and readback, rollback, page protections, foreign-byte preservation, and HUD toggling that preserves startup skip. These checks use a synthetic child and do not establish game startup or visual behavior.

The repaired desktop shortcut launched v0.2.1 and the game. Launcher readback showed the startup patch and all four HUD patches active; the game process remained active and responding. The user confirmed the game opened successfully from the repaired desktop shortcut. The game displayed an NVIDIA driver download advisory; selecting No continued without a driver change.

This session did not continuously capture the startup-logo sequence or freshly verify flight HUD visibility/motion/alignment, camera cycling, or mission transitions. The game was left running for the user, so normal exit was not tested in this session. No independent visual title/main-menu assertion is made beyond the user's successful-opening confirmation. Historical results below apply only to their named launcher and game builds.

The tested v0.2.1 launcher SHA-256 is:

```text
CCB1C15022731F06A0DDB94FAB4803F3F903A82CC269991427ADFBD24A482A97
```

Sanitized current checks are recorded in [PUBLICATION-CHECKS.json](PUBLICATION-CHECKS.json).

## Historical version 0.2.0, 13 October 2026

The final v0.2.0 launcher passed the supported executable's full SHA-256, size, Steam build, AMD64 PE layout, startup comparison/branch target, and all five instruction-context checks. Its source and build script match the tested package, subject to the repository's text newline normalization.

All **21 synthetic cross-process checks passed**. Coverage includes the four camera gate semantics, full-file hashing and unsupported inputs, guarded writes and exact readback, rollback and page protections, mixed intro/HUD transactions, rewritten-comparison rejection, foreign-byte preservation, and HUD toggles that leave startup skip active. A synthetic child also executes the original `JZ` and patched `JNO`: the patched branch reaches completion for zero, nonzero, and high-bit counts, and rollback restores the original zero-only behavior.

A live session with v0.2.0 reached the title screen and main menu. The user directly confirmed that the startup logos were skipped. Launcher readback showed startup skip and all four HUD patches active through the session. The game exited normally with code **0**, and the installed executable's hash was unchanged before and after.

These observations establish the tested startup result. Continuous footage of the earliest startup frames was not recorded. v0.2.0 flight HUD visibility, changing telemetry, alignment, a visual enabled/disabled comparison, camera cycling, and campaign transitions were not assessed in that session. Active memory bytes alone do not establish those visual results.

The earlier standalone experimental data-asset intro package did not skip logos in the reported session. Its three owned files were removed after that session exited; v0.2.0 uses a process-memory branch patch and needs no asset override or loader.

The release candidate launcher SHA-256 is:

```text
5880CC277A9A3D08F45A54E0170BEFD0FE21886A120DE74ECBA79880B1FAB3F1
```

Sanitized checks are recorded in [PUBLICATION-CHECKS.json](PUBLICATION-CHECKS.json). Session PIDs, personal paths, saves, local logs, and private analysis files are excluded from publication.

## Historical v0.1.1 HUD evidence

The existing [gameplay screenshot](images/third-person-hud.jpg), captured on 13 October 2026 using v0.1.1, shows an F/A-18C from behind in Free Flight at San Salvacion North Coast. The pitch ladder, compass, speed/altitude tapes, and central aircraft reference mark are visible. The displayed heading is 270, speed 620, and altitude 6999.

The original image is 3840 x 2160 pixels, 662,621 bytes, SHA-256:

```text
A38668CBC287B7109CD5A20083A1E687FEE5CD31686CE68C76C5EA8D5D6EB061
```

That frame establishes visibility for v0.1.1, whose four HUD byte changes are identical to v0.2.0. It does not independently verify v0.2.0 flight behavior or establish dynamic telemetry, pitch/bank/FOV alignment, same-flight visual comparison, or transitions. v0.1.1 also passed its original 13 synthetic checks and supported-build verification.

## Remaining visual assessment

Using v0.2.3 on build 27524536, launch from the updated desktop shortcut and visually confirm skipped logos and chase-view instruments through changing pitch, bank, heading, speed, and altitude. Compare Ctrl+Alt+F8 enabled/disabled views in the same flight, then check camera cycling, freelook, target tracking, FOV changes, pause/cutscenes, restart, and mission transitions. Check startup skip alone with `--no-hud` as a separate launch mode.
