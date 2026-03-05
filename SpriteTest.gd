extends Node2D

const FRAMES_3:int = 3
const FRAMES_8:int = 8

var playing:bool = false

var speed_ms:int = 150
var frame_timer:float = 0.0
var frame_index:int = 0

# logical animation group
var group_index:int = 0
var group_wrap:int = 200

var notes:Dictionary = {}
var save_path:String = "user://animation_notes.json"

var sprites:Array[AnimatedSprite2D] = []
var sprite_frame_counts:Dictionary = {}

var frame_label:Label
var note_input:LineEdit


func _ready()->void:
	setup_nodes()
	load_notes()
	update_display()


func setup_nodes()->void:

	sprites.clear()
	sprite_frame_counts.clear()

	for child:Node in get_children():

		if child is AnimatedSprite2D:

			var spr:AnimatedSprite2D = child as AnimatedSprite2D
			sprites.append(spr)

			var frames:SpriteFrames = spr.sprite_frames
			var max_frames:int = 0

			if frames != null and frames.has_animation(spr.animation):
				max_frames = frames.get_frame_count(spr.animation)

			sprite_frame_counts[spr] = max_frames

	frame_label = Label.new()
	frame_label.position = Vector2(20,20)
	add_child(frame_label)

	note_input = LineEdit.new()
	note_input.position = Vector2(20,45)
	note_input.size = Vector2(340,24)
	add_child(note_input)


func _process(delta:float)->void:

	if playing:

		frame_timer += delta * 1000.0

		if frame_timer >= speed_ms:
			frame_timer = 0
			frame_index += 1

	update_display()


func compute_frame(sprite:String, max_frames:int)->int:

	var anim:int = group_index
	var local:int = frame_index

	# -------- SHEET 1 --------
	if sprite == "AnimatedSprite2DSheet1":

		if anim < 16:
			var start:int = anim * FRAMES_8
			return start + (local % FRAMES_8)

		anim -= 16
		var start2:int = 128 + anim * FRAMES_3
		return start2 + (local % FRAMES_3)


	# -------- SHEET 4 --------
	if sprite == "AnimatedSprite2DSheet4":

		if anim < 8:
			var start4:int = anim * FRAMES_8
			return start4 + (local % FRAMES_8)

		anim -= 8
		var start5:int = 64 + anim * FRAMES_3
		return start5 + (local % FRAMES_3)


	# -------- SHEET 2 & 3 --------
	var start3:int = anim * FRAMES_3

	if start3 >= max_frames:
		start3 = max_frames - FRAMES_3

	return start3 + (local % FRAMES_3)


func update_display()->void:

	for spr:AnimatedSprite2D in sprites:

		var max_frames:int = sprite_frame_counts[spr]

		if max_frames <= 0:
			continue

		var frame:int = compute_frame(spr.name, max_frames)

		if frame >= max_frames:
			frame = max_frames - 1

		spr.frame = frame

	frame_label.text = "Animation: " + str(group_index) + " Frame: " + str(frame_index)

	var key:String = str(group_index)

	if notes.has(key):
		var entry:Dictionary = notes[key]
		if entry.has("note"):
			note_input.text = entry["note"]


func next_anim_group()->void:

	group_index += 1

	if group_index >= group_wrap:
		group_index = 0

	frame_index = 0


func prev_anim_group()->void:

	group_index -= 1

	if group_index < 0:
		group_index = group_wrap - 1

	frame_index = 0


func save_note()->void:

	var key:String = str(group_index)

	var entry:Dictionary = {
		"note":note_input.text,
		"speed_ms":speed_ms
	}

	notes[key] = entry

	save_notes()


func save_notes()->void:

	var file:FileAccess = FileAccess.open(save_path,FileAccess.WRITE)

	if file == null:
		return

	file.store_string(JSON.stringify(notes))
	file.close()


func load_notes()->void:

	if not FileAccess.file_exists(save_path):
		notes = {}
		return

	var file:FileAccess = FileAccess.open(save_path,FileAccess.READ)

	if file == null:
		notes = {}
		return

	var data:String = file.get_as_text()
	file.close()

	var parsed:Variant = JSON.parse_string(data)

	if parsed == null or not(parsed is Dictionary):
		notes = {}
	else:
		notes = parsed


func _input(event:InputEvent)->void:

	if event.is_action_pressed("ui_right"):
		next_anim_group()

	if event.is_action_pressed("ui_left"):
		prev_anim_group()

	if event is InputEventKey:

		var ev:InputEventKey = event as InputEventKey

		if ev.pressed:

			if ev.keycode == KEY_SPACE:
				playing = !playing

			if ev.keycode == KEY_ENTER:
				save_note()
