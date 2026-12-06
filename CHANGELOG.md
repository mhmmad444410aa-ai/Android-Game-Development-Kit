# Changelog

## 2026-11-30
- Fix Android CI and signed release SDK provisioning: run android-actions/setup-android before sdkmanager. The original CI failed with exit 127 (sdkmanager not found); Gradle app tasks had not run. Pinned setup action to upstream v3 commit. Revalidation pending.
- Existing Godot smoke checks passed on the initial commit.

## 2026-12-01
- Fix SDK setup action default package list: obsolete `tools` package caused exit 1. Explicitly install `platform-tools` and retain the existing API 36 installation step. Applies to CI and signed release. Revalidation pending.

## 2026-12-02
- Android CI on the previous revision passed. Add a dependency-free locale key validation gate to debug CI and signed release for Arabic, British English and Brazilian Portuguese. New CI validation pending.

## 2026-12-03
- Confirm Android CI passed on the translation-validation revision.
- Godot 3D: prevent touch-to-mouse duplicate input, ignore emulated mouse events, and make the score HUD transparent to pointer input. Document physical-device validation requirement. New smoke checks pending.

## 2026-12-06
- Confirm prior Godot smoke tests passed. Add real rendered screenshots of both Godot starters to CI using Xvfb and ImageMagick; retain headless checks. Screenshots are desktop previews, not Android device acceptance evidence. New CI pending. No external art or game code added.
