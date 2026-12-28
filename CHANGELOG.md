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

## 2026-12-11
- Add separate Godot 4.4.1 Android debug export matrix with ARM ABI, signature, package and SHA-256 checks. Enable required ETC2/ASTC imports. Test-only signing is ephemeral; no production credentials. CI and device validation pending.

## 2026-12-15
- Reconcile Android debug APK verification with the merged Godot export pipeline. Preserve both changes; verify signature, package metadata and SHA-256 before upload. Prior branch CI passed; combined revision CI pending.

## 2026-12-17
- Reconcile the previously successful Godot desktop screenshot workflow with current main, preserving Android APK verification and Godot Android export. Capture real rendered previews for both templates; these are not physical-device acceptance evidence. Combined revision CI pending. No external game assets or runtime dependencies added.

## 2026-12-18
- Godot 3D: add original procedural arena geometry, target ring and pedestal, ambient lighting, directional shadows, readable score outline and short target spawn animation. Preserve touch/mouse deduplication and hit radius. No imported assets or runtime dependencies. CI and device validation pending.

## 2026-12-24
- Godot 3D: add earned virtual coins, four target colours, offline purchase/equip flow and validated local save loading. No external assets, payments or dependencies. CI and device validation pending.

## 2026-12-25
- Godot 3D shop: localise HUD, colour names and purchase/equip labels for English, Arabic and Brazilian Portuguese; set Arabic shop layout direction. Original strings, no external assets or dependencies. Previous shop revision passed CI; new revision pending device and CI checks.

## 2026-12-28
- Godot 3D shop: add original procedural cart icon, larger text and spaced touch targets. No external assets or dependencies. Previous translated revision passed both Godot workflows; new revision pending CI and device checks.
