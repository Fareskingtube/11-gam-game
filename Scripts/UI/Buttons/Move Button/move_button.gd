extends Button

@export var index = 0

const CLOSED_OFFSET := Vector2(0, 1000)
const SLIDE_TIME := 0.15
const STAGGER := 0.06

@onready var drop_up_margin_container: MarginContainer = $DropUpMarginContainer
@onready var moves_container: VBoxContainer = $"DropUpMarginContainer/MovesContainer"
const CLOSE_BUTTON_THEME := preload("uid://hh7u0ojfu5h8")

var _start_theme := self.theme
var _buttons: Array[Button] = []
var _tween: Tween = null
var _open := false


func _on_pressed() -> void:
	_toggle(not _open)

func _ready() -> void:
	for child in moves_container.get_children():
		if child is Button:
			_buttons.append(child)
	_reset()
	

func _toggle(should_open: bool) -> void:
	_open = not _open
	drop_up_margin_container.visible = should_open
	if should_open:
		self.text = "X"
		self.theme = CLOSE_BUTTON_THEME
	else:
		self.text = ""
		self.theme = _start_theme
	if !should_open:
		_reset()
	_tween = create_tween().set_parallel()
	
	var count := _buttons.size() 
	
	for i in count:
		var step := 1 if should_open else count - 1 - i
		var target := Vector2.ZERO if should_open else CLOSED_OFFSET
		var ease_type := Tween.EASE_OUT if should_open else Tween.EASE_IN
		_tween.tween_property(_buttons[i], "offset_transform_position", target, SLIDE_TIME).set_delay(step * STAGGER).set_ease(ease_type)
	
	_tween.tween_property(drop_up_margin_container, "modulate", Color.WHITE if should_open else Color.TRANSPARENT, SLIDE_TIME)
	
	#if should_open:
		#if _tween and _tween.is_valid():
			#_tween.chain().tween_callback(func() -> void: _reset())
		#else:
			#_reset()
	
func _reset() -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	drop_up_margin_container.visible = false
	drop_up_margin_container.modulate = Color.TRANSPARENT
	_open = false
	for button in _buttons:
		button.offset_transform_position =  CLOSED_OFFSET
		
