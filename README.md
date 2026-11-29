# Android & Game Development Kit

مركز تطوير قابل لإعادة الاستخدام لتطبيقات Android وألعاب Godot. 

| Directory | Purpose |
|---|---|
| templates/android-compose | Kotlin + Compose + MVVM + DataStore starter |
| templates/godot-2d | Playable touch puzzle starter |
| templates/godot-3d | Playable 3D target game starter |
| catalog | External libraries, apps, assets and licenses |
| integrations | Huawei Ads, localization and reusable contracts |
| quality | Tests and publication gates |
| build | Signing and export guides |
| .github/workflows | CI and signed Android release |

## Start
Copy one template into a new repository, change package/name and implement genuinely distinct functionality. Do not publish the sample unchanged. Keep Arabic RTL, English (UK), Portuguese (Brazil); no music by default. Offline-first; no Firebase required. 
Android: JDK 17, Gradle 8.11.1, SDK 36. Godot: 4.4.1 baseline, compatibility renderer. See each README.
External projects are indexed, not copied or relicensed. Check their licenses and asset provenance at the chosen revision. No ad IDs or signing secrets in public git.
CI is a starting point; successful build and device acceptance must be confirmed per project. Godot Android export requires SDK, matching templates, export preset and signing configuration.
