# Changelog

## 2026-11-30
- Fix Android CI and signed release SDK provisioning: run android-actions/setup-android before sdkmanager. The original CI failed with exit 127 (sdkmanager not found); Gradle app tasks had not run. Pinned setup action to upstream v3 commit. Revalidation pending.
- Existing Godot smoke checks passed on the initial commit.
