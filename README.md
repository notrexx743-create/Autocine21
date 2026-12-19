# AutoCine V21 — Flashback Companion (NotRexx)

Target: Minecraft Java 1.21.11, Fabric, Java 21. Recommended Flashback build: 0.39.10 for 1.21.11.

## v0.3.0 prototype
- Detects whether Flashback is installed.
- Does not take over Flashback's camera or FOV; Flashback remains responsible for camera paths and video export.
- `G`: start/stop replay analysis. While playback runs, AutoCine samples visible player health and creates a PvP + storytelling shot plan.
- `O`: legacy camera toggle when Flashback is absent.
- `P`, `K`, `L`: legacy camera settings (when not using Flashback).
- On stopping analysis, writes JSON to `config/autocine/shot-plans/`.

## Important integration status
This build is a Flashback-aware analysis/shot-planning prototype, NOT yet a native Flashback timeline writer. The generated JSON is AutoCine's own planning format; it cannot be imported as a Flashback project. Native keyframe insertion requires a supported Flashback public API or a version-pinned adapter against Flashback's internal timeline model. Flashback's source is published under a custom license; this project does not copy or redistribute Flashback code.

The current PvP detector observes health changes in the replay world while it is playing. It cannot infer every kill, combo, shield break, or attack from events that are not exposed to the live client world.

## Build on Windows
1. Install JDK 21.
2. Open PowerShell in this folder.
3. Run `Set-ExecutionPolicy -Scope Process Bypass` if needed.
4. Run `./build.ps1`.
5. Output: `build/libs/autocine-v21-0.3.0.jar`.

First build requires internet access for Gradle and Fabric/Minecraft dependencies. Build has not been run in this environment.
