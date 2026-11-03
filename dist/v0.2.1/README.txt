ACE COMBAT 8 Startup Skip + Third-Person HUD v0.2.1

Windows x64. Steam app 2288340, build 26002268 only.
Supported game executable: 551,201,904 bytes. SHA-256:
3E47FD42858D1F2B81E59D7F57394A014C0EB6AAF4C02EE3DA351B6A42936BE2

1. Extract the entire release into a separate writable folder. Close AC8.
2. Leave Steam running and signed in.
3. Run AC8NoIntroHUD.exe or Launch-Intro-and-HUD.cmd for both features.
4. Use offline campaign/single-player. Keep the launcher open until exit.
5. Ctrl+Alt+F8 toggles only the HUD while the game has focus.

The .cmd launchers keep errors visible on failure and close automatically
after successful sessions. Desktop shortcuts can point to
Launch-Intro-and-HUD.cmd to use this behavior.

For startup skip alone, run Launch-Intro-Only.cmd or:
  AC8NoIntroHUD.exe --no-hud
For a different Steam library:
  AC8NoIntroHUD.exe --game "D:\SteamLibrary\steamapps\common\ACE COMBAT 8\Game\Binaries\Win64\AceCombat8.exe"

No PAK, DLL, or UE4SS installation is needed. The startup sequence is
skipped through an existing completion path; campaign cutscene routines
are unchanged. The four HUD replacement values match HUD v0.1.1 at revalidated addresses. No game files, saves,
or input bindings are written by the launcher. Normal Steam launch uses
original startup/HUD behavior. Delete the extracted folder after exiting
the game and launcher to remove it. Runtime logs appear in logs/.

Read-only installed-build check:
  AC8NoIntroHUD.exe --verify
Synthetic checks without launching the game:
  AC8NoIntroHUD.exe --self-test

This update fixes the launch refusal after the game changed to build
26002268. The new executable and all five relocated patch contexts are
checked exactly; unknown builds are still refused.

Supported-build verification and all 21 synthetic checks passed. The user
confirmed the game opened successfully from the repaired desktop shortcut,
with all five patch readbacks active. The game was left running, so normal
exit was not tested. Skipped logos and flight HUD behavior have not been
freshly verified for v0.2.1. See README.md and docs/VALIDATION.md for the
validation scope and historical evidence from earlier versions.

After an old experimental intro-data session exits, use that package's
original uninstall tool before switching to this installation-free version.

https://github.com/thunderrun/ace-combat-8-third-person-hud
