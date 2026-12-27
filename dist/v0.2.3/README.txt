ACE COMBAT 8 Startup Skip + Third-Person HUD v0.2.3

Windows x64. Steam app 2288340, build 27524536 only.
Supported game executable: 533,229,168 bytes. SHA-256:
B44172256587EC1C297AE4984575483CF834CE06B716F1B36A64C5805E4B1634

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
are unchanged. The four HUD replacement values match HUD v0.1.1 at
revalidated addresses. No game files, saves, or input bindings are written
by the launcher. Normal Steam launch uses original startup/HUD behavior.
Delete the extracted folder after exiting the game and launcher to remove
it. Runtime logs appear in logs/.

Read-only installed-build check:
  AC8NoIntroHUD.exe --verify
Synthetic checks without launching the game:
  AC8NoIntroHUD.exe --self-test

v0.2.3 supports Steam build 27524536. Unknown builds are refused.
The launcher checks the exact PE image size and confirms that the four
HUD routines call the expected camera getter before starting the game.

Installed-build verification and all 22 self-tests passed. A desktop
shortcut launch reached the shader compilation screen with all five
changes verified in memory. The logo skip and in-flight HUD have not
been visually verified on this build. See VALIDATION.json in the ZIP.

After an old experimental intro-data session exits, use that package's
original uninstall tool before switching to this installation-free version.

https://github.com/thunderrun/ace-combat-8-third-person-hud
