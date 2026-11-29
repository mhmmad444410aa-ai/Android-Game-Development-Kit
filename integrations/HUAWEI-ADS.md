# Huawei Ads integration
Default OFF until the current official SDK is integrated and tested. No real ad identifiers or credentials in the kit. Read current Huawei documentation and use official Kotlin demo. Verify Maven repository, SDK version, manifest permissions, initialization and lifecycle callbacks. Keep ad identifiers per app via local build config; identifiers are not signing secrets but should not be reused across apps.
- Banner: reserved non-overlapping space on home and gameplay screens only if appropriate; never obstruct controls.
- Interstitial: natural level break, frequency cap, no startup or exit trap, no interruption during play.
- Privacy and consent: apply regional rules, age classification and child-directed ad policy; disable personalized ads/ads entirely if required. No ad requests before applicable consent.
- Godot: implement Android plugin using current Godot Android plugin API and a custom Gradle export; test on actual Huawei device.
- Test IDs first; confirm requests, fill, display, close, offline behavior and consent with logs. Real monetization only after validation.
This is an integration guide, not a working Huawei SDK integration.
