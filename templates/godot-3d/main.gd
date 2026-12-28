extends Node3D
var score := 0
var coins := 0
var owned: Array[int] = [0]
var selected := 0
const PRICES = [0, 10, 50, 10000]
const COLOURS = ["#16b8a6", "#478cff", "#ed7851", "#ffd17a"]
const SAVE_PATH = "user://target_shop.cfg"
var shop := VBoxContainer.new()
var shop_toggle := Button.new()
var shop_buttons: Array[Button] = []
var label := Label.new()
var target := MeshInstance3D.new()
var camera := Camera3D.new()
var rng := RandomNumberGenerator.new()
var pulse: Tween
var target_visual := MeshInstance3D.new()
var pedestal := MeshInstance3D.new()

func _ready() -> void:
    rng.randomize()
    camera.position = Vector3(0, 5, 10)
    add_child(camera)
    camera.look_at(Vector3.ZERO)
    camera.current = true
    var world := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_COLOR
    environment.background_color = Color("#101e32")
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color("#b4c9e8")
    environment.ambient_light_energy = 0.65
    world.environment = environment
    add_child(world)
    var light := DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-50, -30, 0)
    light.light_energy = 1.15
    light.shadow_enabled = true
    add_child(light)
    var floor_mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(12, 12)
    floor_mesh.mesh = plane
    floor_mesh.material_override = _material(Color("#243d52"), 0.9)
    add_child(floor_mesh)
    # Low-poly arena markings use original procedural geometry.
    for i in range(-5, 6):
        _strip(Vector3(float(i), 0.012, 0), Vector3(0.018, 0.012, 10))
        _strip(Vector3(0, 0.012, float(i)), Vector3(10, 0.012, 0.018))
    var base := CylinderMesh.new()
    base.top_radius = 0.82
    base.bottom_radius = 0.92
    base.height = 0.12
    pedestal.mesh = base
    pedestal.material_override = _material(Color("#53728b"), 0.7)
    add_child(pedestal)
    var sphere := SphereMesh.new()
    sphere.radius = 0.65
    sphere.height = 1.3
    target_visual.mesh = sphere
    var mat := _material(Color("#16b8a6"), 0.28)
    mat.metallic = 0.25
    target_visual.material_override = mat
    target.add_child(target_visual)
    var ring := MeshInstance3D.new()
    var torus := TorusMesh.new()
    torus.inner_radius = 0.69
    torus.outer_radius = 0.76
    torus.rings = 24
    torus.ring_segments = 12
    ring.mesh = torus
    ring.rotation_degrees.x = 25
    ring.material_override = _material(Color("#ffd17a"), 0.45)
    target.add_child(ring)
    add_child(target)
    var hud := CanvasLayer.new()
    add_child(hud)
    label.position = Vector2(24, 40)
    label.add_theme_font_size_override("font_size", 34)
    label.add_theme_color_override("font_color", Color("#f8e4b5"))
    label.add_theme_color_override("font_outline_color", Color("#101e32"))
    label.add_theme_constant_override("outline_size", 8)
    label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    hud.add_child(label)
    _load_shop()
    shop_toggle.text = _shop_text("shop")
    # Original vector cart icon, rasterised locally by Godot; no external assets.
    var cart := Image.new()
    var svg := '<svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 32 32"><path d="M3 5h4l4 16h15l3-12H9" fill="none" stroke="#ffffff" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/><circle cx="13" cy="26" r="2.5" fill="#ffffff"/><circle cx="24" cy="26" r="2.5" fill="#ffffff"/></svg>'
    if cart.load_svg_from_string(svg) == OK:
        shop_toggle.icon = ImageTexture.create_from_image(cart)
    shop_toggle.add_theme_font_size_override("font_size", 24)
    shop_toggle.position = Vector2(24, 100)
    shop_toggle.custom_minimum_size = Vector2(140, 64)
    hud.add_child(shop_toggle)
    shop.layout_direction = Control.LAYOUT_DIRECTION_RTL if TranslationServer.get_locale().begins_with("ar") else Control.LAYOUT_DIRECTION_LTR
    shop.add_theme_constant_override("separation", 10)
    shop.position = Vector2(24, 180)
    hud.add_child(shop)
    shop.hide()
    shop_toggle.pressed.connect(func(): shop.visible = not shop.visible)
    for i in range(PRICES.size()):
        var button := Button.new()
        button.custom_minimum_size = Vector2(280, 68)
        button.add_theme_font_size_override("font_size", 22)
        button.pressed.connect(_choose_colour.bind(i))
        shop.add_child(button)
        shop_buttons.append(button)
    _update_shop()
    _refresh()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch and event.pressed:
        _tap(event.position)
    elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
        _tap(event.position)

func _tap(point: Vector2) -> void:
    if shop.visible:
        return
    if camera.is_position_behind(target.global_position):
        return
    var screen := camera.unproject_position(target.global_position)
    var edge := camera.unproject_position(target.global_position + camera.global_transform.basis.x * 0.65)
    if point.distance_to(screen) <= maxf(35.0, screen.distance_to(edge)):
        score += 1
        coins += 1
        _save_shop()
        _update_shop()
        _refresh()

func _refresh() -> void:
    label.text = _shop_text("hud") % [score, coins]
    target.position = Vector3(rng.randf_range(-2, 2), 0.77, rng.randf_range(-2, 2))
    pedestal.position = Vector3(target.position.x, 0.06, target.position.z)
    # Animate only the visual, preserving the existing hit-test radius.
    if pulse != null and pulse.is_valid():
        pulse.kill()
    target_visual.scale = Vector3.ONE * 0.85
    pulse = create_tween()
    pulse.tween_property(target_visual, "scale", Vector3.ONE, 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _material(colour: Color, roughness: float) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = colour
    material.roughness = roughness
    return material

func _strip(at: Vector3, dimensions: Vector3) -> void:
    var strip := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    strip.mesh = mesh
    strip.position = at
    strip.material_override = _material(Color("#38546b"), 1.0)
    add_child(strip)


func _choose_colour(index: int) -> void:
    if index < 0 or index >= PRICES.size():
        return
    if not owned.has(index):
        if coins < PRICES[index]:
            return
        coins -= PRICES[index]
        owned.append(index)
    selected = index
    _save_shop()
    _update_shop()

func _update_shop() -> void:
    var material := target_visual.material_override as StandardMaterial3D
    material.albedo_color = Color(COLOURS[selected])
    label.text = _shop_text("hud") % [score, coins]
    var names := [_shop_text("teal"), _shop_text("blue"), _shop_text("coral"), _shop_text("gold")]
    for i in range(shop_buttons.size()):
        var button := shop_buttons[i]
        var status := _shop_text("selected") if i == selected else (_shop_text("equip") if owned.has(i) else str(PRICES[i]))
        button.text = "%s — %s" % [names[i], status]
        button.disabled = i == selected or (not owned.has(i) and coins < PRICES[i])

func _save_shop() -> void:
    var config := ConfigFile.new()
    config.set_value("shop", "coins", coins)
    config.set_value("shop", "owned", owned)
    config.set_value("shop", "selected", selected)
    if config.save(SAVE_PATH) != OK:
        push_warning("Could not save local shop progress")

func _load_shop() -> void:
    var config := ConfigFile.new()
    if config.load(SAVE_PATH) != OK:
        return
    var saved_coins: Variant = config.get_value("shop", "coins", 0)
    if saved_coins is int:
        coins = maxi(0, saved_coins)
    var saved_owned: Variant = config.get_value("shop", "owned", [])
    if saved_owned is Array:
        for item in saved_owned:
            if item is int and item >= 0 and item < PRICES.size() and not owned.has(item):
                owned.append(item)
    var saved_selected: Variant = config.get_value("shop", "selected", 0)
    if saved_selected is int and owned.has(saved_selected):
        selected = saved_selected

# Original, dependency-free strings; English fallback for unsupported locales.
func _shop_text(key: String) -> String:
    var language := TranslationServer.get_locale().get_slice("_", 0).get_slice("-", 0)
    var strings := {
        "en": {"shop": "Shop", "hud": "Score: %d | Coins: %d", "teal": "Teal", "blue": "Blue", "coral": "Coral", "gold": "Gold", "selected": "Selected", "equip": "Equip"},
        "ar": {"shop": "المتجر", "hud": "النقاط: %d | العملات: %d", "teal": "فيروزي", "blue": "أزرق", "coral": "مرجاني", "gold": "ذهبي", "selected": "محدد", "equip": "استخدام"},
        "pt": {"shop": "Loja", "hud": "Pontos: %d | Moedas: %d", "teal": "Turquesa", "blue": "Azul", "coral": "Coral", "gold": "Dourado", "selected": "Selecionado", "equip": "Equipar"}
    }
    return str(strings.get(language, strings["en"]).get(key, key))
