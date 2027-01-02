extends Node2D
@export var move_speed := 220.0
@export var knob_speed := 0.03
@export var tolerence_pixels := 40
@export var draw_area: ColorRect
@export var traces_line: Light2D
@export var stylus: Node2D
@export var knoba: Node2D
@export var knobb: Node2D
@export var star_image: Polygon2D
@export var star_scale  := 1.0 #for now mb it changes idk so yh 
var star_offsets:= PackedVector2Array()
var drawed_points:= PackedVector2Array()
var has_origin:= false#hmmm i need a origin boolean so yh
var cursor_position:= Vector2.ZERO

func _ready() -> void:
	_load_star_from_polygon()
func _load_star_from_polygon() -> void:
	star_offsets.clear()
	if star_image ==  null or  star_image.polygon.size() < 2:
		return
	var polygon := star_image.polygon
	var anchor := polygon[0]
	for p in polygon:
		star_offsets.append((p - anchor) * star_scale)#well just in case i change the scale
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if draw_area == null:
			return
		if has_origin and drawed_points.size() > 1:
			return
		var mouse_event := event as InputEventMouseButton
		var local_click : Vector2 = mouse_event.position - draw_area.global_position #idk any other name to give it
		var bounds_of_area := Rect2(Vector2.ZERO, draw_area.size)
		
