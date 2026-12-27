# ACE COMBAT 8 Startup Skip + Third-Person HUD

This Windows x64 launcher skips the startup notice sequence and keeps the game's native flight instruments updating in third-person chase view. **v0.2.3 supports Steam build 27524536**. Run the launcher for both features or use `--no-hud` for startup skip alone.

In a launch test, the desktop shortcut opened the game to the shader compilation screen. The launcher verified the startup change and all four HUD changes in memory. Installed-build verification and all 22 self-tests passed. The startup logos and in-flight HUD have not been visually verified on this build. See [validation](docs/VALIDATION.md).

![Native flight instruments visible in third-person chase view using v0.1.1](docs/images/third-person-hud.jpg)

*Historical v0.1.1 screenshot: F/A-18C, Free Flight, San Salvacion North Coast, 13 October 2026. This image shows an earlier launcher version.*

## Compatibility

- Windows x64, Steam app **2288340**, build **27524536** only.
- Supported `AceCombat8.exe`: **533,229,168 bytes**, SHA-256 `B44172256587EC1C297AE4984575483CF834CE06B716F1B36A64C5805E4B1634`.
- Offline campaign and single-player use. Detected anti-cheat processes or modules prevent launch or stop monitoring.

The launcher checks the full executable hash, PE layout, Steam manifest when available, and five instruction contexts. Unknown executables are refused. For earlier builds, use [v0.2.2](https://github.com/thunderrun/ace-combat-8-third-person-hud/releases/tag/v0.2.2) for 26581806, v0.2.1 for 26002268, or v0.2.0 for 25201480.

## Download and run

Download the [v0.2.3 ZIP](https://github.com/thunderrun/ace-combat-8-third-person-hud/releases/download/v0.2.3/AC8NoIntroHUD-v0.2.3.zip) and extract it into a separate writable folder. The repository copy is under `dist/v0.2.3`.

1. Close ACE COMBAT 8 and let any previous mod launcher finish cleanup. Leave Steam running and signed in.
2. Run `AC8NoIntroHUD.exe` or `Launch-Intro-and-HUD.cmd` from the extracted folder for both features. Repository users can find these files in `dist/v0.2.3`.
3. Enter campaign or a single-player free mission and switch to chase view using your configured camera control.
4. Keep the launcher open until the game exits. **Ctrl+Alt+F8** toggles only the four HUD changes while the game has focus. Startup skip stays enabled.

The `.cmd` launchers keep an error visible if startup fails and close automatically after a successful session. Keep the extracted folder in a permanent location and create a desktop shortcut to `Launch-Intro-and-HUD.cmd`. When upgrading, point the shortcut to the new folder.

For startup skip alone, run `Launch-Intro-Only.cmd` or use this command from the extracted folder.

```powershell
.\AC8NoIntroHUD.exe --no-hud
```

For another Steam library, pass the path to the game executable.

```powershell
.\AC8NoIntroHUD.exe --game 'D:\SteamLibrary\steamapps\common\ACE COMBAT 8\Game\Binaries\Win64\AceCombat8.exe'
```

No PAK, DLL, or UE4SS installation is needed. Logs and status JSON appear in `logs` beside the launcher. Use `--output PATH` to select another directory. The previous standalone experimental data-asset intro packages did not skip logos in the reported test. After their game session exits, use their original uninstall tool before switching to this version.

## Scope and removal

Startup skip takes the game's existing notice-completion path to skip the CESA notice, publisher and middleware logos, manufacturer copyright, fiction disclaimer, and ACES movie. Campaign and gameplay cutscene routines are unchanged.

The HUD changes retain the same four comparison-immediate replacements as v0.1.1 at revalidated addresses for build 27524536. They permit camera value 2 through the existing native pitch ladder, compass, speed/altitude tape, and aircraft reference mark updates. Camera selection and input bindings are unchanged.

All five changes exist only in the launched game process's memory and disappear when it exits. The launcher does not edit installed game files or write saves. Normal gameplay may update saves. To remove it, exit the game and launcher, then delete the extracted folder. Normal Steam launch uses the game's original startup and HUD behavior.

## Check and build

Run these checks in the extracted folder without launching the game.

```powershell
.\AC8NoIntroHUD.exe --verify
.\AC8NoIntroHUD.exe --self-test
```

`--verify` checks the installed executable, the five guarded instruction contexts, and the shared camera getter called by all four HUD routines. `--self-test` runs **22 synthetic checks**, including camera getter and patch offset checks, executed startup branch behavior, rollback, page protections, foreign-byte preservation, and HUD toggles that leave startup skip active.

To build, install Visual Studio 2022 C++ Build Tools with the Windows SDK, then run from the repository root:

```powershell
.\scripts\build-launcher.ps1 -Test -Output .\build\AC8NoIntroHUD-rebuilt.exe
```

The script expects the standard Visual Studio 2022 Build Tools installation path. Adjust `$devCommand` for another installation. Compiler timestamps may change rebuilt binary hashes.

[src/launcher.cpp](src/launcher.cpp) contains the implementation and synthetic tests. [docs/PATCHES.md](docs/PATCHES.md) describes the five bytes, and [CHANGELOG.md](CHANGELOG.md) records version changes. Users supply their own game; game binaries, assets, saves, machine-specific session logs, and third-party tools are excluded.

References from the original HUD investigation: [AC8 Mod Control](https://github.com/JustBlan1984/AC8-Mod-Control), [AC8 UEVR UI fix](https://github.com/lovezzzxxx/ace-combat-8-uevr-ui-fix), and [Ghidra](https://github.com/NationalSecurityAgency/ghidra).
