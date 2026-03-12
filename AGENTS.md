# Repository Guidelines

## Project Structure & Module Organization
This repository is for a custom SDDM theme for the Moriarty laptop. Organize theme files the way SDDM expects them and keep UI assets close to the QML that uses them.

Recommended layout:
- `theme.conf` for theme metadata and defaults
- `Main.qml` as the main entry point
- `components/` for reusable QML items such as clocks, prompts, and session selectors
- `assets/` for wallpapers, icons, and branding images
- `tests/` for preview helpers or validation scripts if added later

Keep component names descriptive, for example `LoginForm.qml` or `PowerActions.qml`.

## Build, Test, and Development Commands
There is no compiled build step for a typical SDDM theme, but contributors should validate changes locally.

Common workflows:
- `sddm-greeter-qt6 --test-mode --theme .` to preview the theme locally
- `qmlformat -i Main.qml components/*.qml` to format QML files when `qmlformat` is available
- `qmllint Main.qml components/*.qml` to catch QML issues before review

If you add scripts for install or preview, place them in `scripts/` and document them here.

## Coding Style & Naming Conventions
Use 4-space indentation in QML, keep property ordering consistent, and prefer readable IDs such as `passwordField` or `sessionButton`. Use `PascalCase` for QML component files and `camelCase` for object IDs, properties, and JavaScript helpers inside QML.

Favor small reusable components over large monolithic QML files. Store image assets with lowercase hyphenated names such as `login-background.jpg`.

## Testing Guidelines
Every UI change should be previewed in SDDM test mode before submission. Verify at minimum:
- layout at the laptop’s target resolution
- keyboard navigation and focus states
- login, shutdown, reboot, and session-selection flows

If a change affects visuals, include before/after screenshots in the pull request.

## Commit & Pull Request Guidelines
Use short imperative commit subjects, for example `Add centered login card` or `Tune Moriarty background contrast`.

Pull requests should include:
- a brief description of the change
- how the theme was tested
- screenshots or screen recordings for UI updates
- any SDDM or Qt version assumptions

## Security & Configuration Tips
Do not hardcode machine-specific secrets or credentials in QML, config, or helper scripts. Keep paths portable so the theme can be installed under standard SDDM theme directories without local edits.
