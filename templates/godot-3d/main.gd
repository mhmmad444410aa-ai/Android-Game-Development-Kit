extends Node3D
var score := 0
var label := Label.new()
var target := MeshInstance3D.new()
var camera := Camera3D.new()
var rng := RandomNumberGenerator.new()

func _ready() -> void:
    rng.randomize()
    camera.position = Vector3(0, 5, 10)
    add_child(camera)
    camera.look_at(Vector3.ZERO)
    camera.current = true
    var light := DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-50, -30, 0)
    add_child(light)
    var floor_mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(12, 12)
    floor_mesh.mesh = plane
    add_child(floor_mesh)
    var sphere := SphereMesh.new()
    sphere.radius = 0.65
    sphere.height = 1.3
    target.mesh = sphere
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color("#16b8a6")
    target.material_override = mat
    add_child(target)
    var hud := CanvasLayer.new()
    add_child(hud)
    label.position = Vector2(24, 40)
    label.add_theme_font_size_override("font_size", 34)
    label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    hud.add_child(label)
    _refresh()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch and event.pressed:
        _tap(event.position)
    elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
        _tap(event.position)

func _tap(point: Vector2) -> void:
    if camera.is_position_behind(target.global_position):
        return
    var screen := camera.unproject_position(target.global_position)
    var edge := camera.unproject_position(target.global_position + camera.global_transform.basis.x * 0.65)
    if point.distance_to(screen) <= maxf(35.0, screen.distance_to(edge)):
        score += 1
        _refresh()

func _refresh() -> void:
    label.text = "Score: %d" % score
    target.position = Vector3(rng.randf_range(-2, 2), 0.65, rng.randf_range(-2, 2))
