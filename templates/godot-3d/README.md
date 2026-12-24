# 3D starter
Open project.godot with Godot 4.4.1. Run the main scene; tap the targets to score. Original minimal prototype. Add varied missions, progressive difficulty, tutorial, accessibility, offline saves, localized UI and licensed assets before publishing. Android export: see ../../build/GODOT-ANDROID.md. No music or third-party assets included.

Input: native screen touches and physical left mouse clicks are handled separately. Mouse events emulated from touch are ignored to avoid duplicate scoring. The score label does not consume pointer events. Verify on a physical Android device before release.

Visual arena: original procedural sphere, torus, pedestal and grid meshes, ambient lighting, directional shadows and a short spawn animation. No imported assets or extra runtime dependencies. Visual changes are a starter, not a publication-ready game. Verify rendering and frame rate on older Android devices.

Local colour shop: earn one virtual coin per target, unlock blue (10), coral (50) or gold (10,000), and equip owned colours for free. Purchases and balance persist in user://target_shop.cfg; no real payments or network. English prototype UI; localisation and physical-device validation remain required.
