extends Control
var score := 0
var target := Button.new()
var title_label := Label.new()
var rng := RandomNumberGenerator.new()

func _ready() -> void:
    rng.randomize()
    var background := ColorRect.new()
    background.color = Color("#16324f")
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    background.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(background)
    title_label.position = Vector2(24, 36)
    title_label.add_theme_font_size_override("font_size", 36)
    add_child(title_label)
    target.text = "★"
    target.custom_minimum_size = Vector2(120, 120)
    target.size = Vector2(120, 120)
    target.add_theme_font_size_override("font_size", 48)
    target.pressed.connect(_hit)
    add_child(target)
    _refresh()

func _hit() -> void:
    score += 1
    _refresh()

func _refresh() -> void:
    title_label.text = "Score: %d" % score
    target.position = Vector2(rng.randf_range(24, 390), rng.randf_range(160, 790))
