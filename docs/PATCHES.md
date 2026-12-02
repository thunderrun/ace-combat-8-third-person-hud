# Native startup and HUD changes

Version 0.2.2 targets Steam build 26581806 and the exact executable hash in the README. Addresses are RVAs relative to the loaded game module.

| Change | Byte RVA | Original | Replacement |
| --- | --- | --- | --- |
| Startup notice completion branch | `0x07B59458` | `84` | `81` |
| Pitch ladder | `0x072EB99D` | `02` | `03` |
| Compass | `0x07236E4B` | `02` | `03` |
| Speed and altitude tapes | `0x072EB22B` | `01` | `02` |
| Aircraft reference / whisky mark | `0x072EA957` | `01` | `02` |

The five sites were relocated for the new build. Their guarded instruction bytes match the earlier sites except for changed relative `CALL` displacements; the replacement values and branch behavior remain unchanged. A 10-region comparison against the baseline build matched eight code regions identically after relocation normalization (the four HUD routines, camera getter, tape flight validity check, startup neighborhood, and startup completion path); the remaining two regions (`startup_progress` and the `startup_transition_callee` window) matched in instruction count and control flow with zero internal branch target differences, differing only by uniform `+0x8` vtable slot shifts (and one `-0x20` field offset in an adjacent sibling function past `startup_transition_callee`). The launcher pins the new full executable hash and each exact relocated guard instead of accepting arbitrary signature matches at runtime.

## Startup skip

`LiveMenuMainNoticeScreenWidget` compares its local sequence count with zero at RVA `0x07B59450`, immediately followed by `JZ` at `0x07B59457`. The patch changes the second opcode byte from `84` to `81`, making it `JNO` with the same displacement and completion target, RVA `0x07B59517`.

`CMP x,0` computes `x-0=x`, so its signed overflow flag is always clear. The patched `JNO` therefore takes the existing native completion path for every sequence count. That path requests state 3 and returns through the common cleanup epilogue. The sequence array and its owned references remain intact for normal cleanup.

A 48-byte guard begins at RVA `0x07B59439`; the changed byte is at guard offset 31. The hash and guard also establish the required zero comparison and unchanged target. No campaign cinematic routine is patched. The suite executes a synthetic zero-comparison branch before and after the opcode change, including zero, nonzero, and high-bit counts.

## HUD gates

The original comparisons admit camera values 0 and 1; the replacement immediates also admit value 2. The four replacement values are unchanged from v0.1.1; their addresses and guards are specific to the supported build. Existing owning-player, aircraft-type, panel, and conditional-branch checks stay intact. The synthetic suite checks all 256 camera byte values and confirms that only value 2 changes acceptance at each gate.

Native HUD rendering includes a separate 3D/widget-to-texture path. Gate acceptance does not by itself prove visibility, alignment, or changing telemetry. The camera provider can return value 2 when context is missing, so replay and transition behavior remain visual test questions.

## Application and recovery

The launcher starts its own game child suspended, validates the remote guards, applies one startup byte and optionally four HUD bytes, reads back every change, restores page protections, and then resumes the child. `--no-hud` selects only the startup byte and does not register the HUD hotkey.

Ctrl+Alt+F8 toggles only the HUD group. Startup readback is checked independently and remains enabled during HUD comparisons. Periodic checks validate selected patches and reject detected anti-cheat modules. Failure recovery restores owned replacement bytes when their surrounding guards still match, preserving unknown bytes. A launch mutex prevents a second copy from starting another game session through the same launcher.

No game files are patched on disk. The source includes short compatibility signatures and synthetic tests; game executable copies, assets, and decompiler dumps are excluded.
