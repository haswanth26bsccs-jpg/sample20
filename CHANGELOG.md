# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [1bc3e5e] - 2026-12-24 21:31:00 IST

- **Progression**: `95b3b9d` --> `f24a46a` --> `1bc3e5e`
- **Old Commit Hash**: `95b3b9d`
- **New Commit Hash**: `1bc3e5e`
- **Timestamp (IST)**: `2026-12-24 21:31:00 IST`
- **Commit Message**: `docs(release): add image preview, profile editing, report export, and README`

### Progression Summary
Added `ImagePreviewScreen` with JPEG/PNG/10 MB validation, replace/remove controls, and cancellable submission from `IdentifyScreen`.
Wired profile name editing and local password change dialogs into `ProfileScreen`.
Added copy/export report summary action to `EncounterReportsScreen`.
Completed `README.md` with SnakeSafe architecture, commands, medical sources, and prototype limitations.

### Keylogger Report
No keylogger `.log` file was recorded in `setup/keylogger/Windows/logs/` for this session (only `.gitkeep` is present).
Because `klog.exe` is not built in this environment, no keystroke comparison could be performed against the staged files.
Changes were applied and verified via `flutter analyze --no-fatal-infos` (0 errors/warnings) and `flutter test` (6/6 passed).

---

## [95b3b9d] - 2026-12-24 21:05:00 IST

- **Progression**: `0bc95d4` --> `95b3b9d`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `95b3b9d`
- **Timestamp (IST)**: `2026-12-24 21:05:00 IST`
- **Commit Message**: `feat: implement SnakeSafe Flutter application prototype`

### Progression Summary
Registered the `commit-progression-changelog-builder` skill for Antigravity in `.agents/skills.json` and added `IMPLEMENTATION_PLAN.md`.
Scaffolded and implemented the SnakeSafe Flutter application in `Source-Code/` with Material 3 light/dark themes, offline persistence, and English/Tamil support.
Built login-free emergency assistance (112), WHO/NCDC-referenced snakebite first aid, encounter safety, 16-species Indian snake encyclopedia, and wildlife quiz.
Added responsible snake identification (labelled demo mode + honest unavailable results), GPS/manual rescuer discovery, private encounter reports, and 6 passing tests.

### Keylogger Report
No keylogger `.log` file was recorded in `setup/keylogger/Windows/logs/` for this session (only `.gitkeep` is present).
Because no compiled keylogger log exists for this session, no keystroke comparison could be performed against the staged files.
Development was executed directly via Antigravity agent file edits and Flutter CLI verification (`flutter analyze` and `flutter test`).

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
