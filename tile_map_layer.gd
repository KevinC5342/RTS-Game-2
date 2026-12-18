extends TileMapLayer

@onready var ground = $Ground
@onready var preview = $Preview

var source_id: int
var selected_tile: Vector2i

var select_mode: bool = false
var preview_tile: Vector2i:
	set(value):
		if preview_tile == value:
			return
		preview.erase_cell(preview_tile)
		preview_tile = value
		preview.set_cell(value, source_id, selected_tile)
		check_placeable()

var placeable: bool = true:
	set(value):
		placeable = value
		if value == false:
			preview.modulate = Color.RED
		else:
			preview.modulate = Color("ffffff6f")

func check_placeable() -> void:
	var atlas_tile: TileSetAtlasSource = preview.tile_set.get_source(source_id)
	var tile_size := Vector2i.ONE
	
	if atlas_tile:
		tile_size = atlas_tile.get_tile_size_in_atlas(selected_tile)
		
	var can_place := true
	for j in range(tile_size.y):
		for i in range(tile_size.x):
			var tile = preview_tile + Vector2i(i, j)
			if tile in BuildingManager.used_tiles:
				can_place = false
				break
		if not can_place:
			break
			
	placeable = can_place

func get_snapped_position(global_pos: Vector2) -> Vector2i:
	var local_pos = ground.to_local(global_pos)
	return ground.local_to_map(local_pos)
	
func _physics_process(_delta: float) -> void:
	if select_mode:
		preview_tile = get_snapped_position(get_global_mouse_position())

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT and select_mode and placeable:
			place_tile(preview_tile)
			select_mode = false
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			ground.erase_cell(preview_tile)
			
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_1:
			select_mode = true
			source_id = 1
			selected_tile = Vector2i(3, 2)
		elif event.keycode == KEY_2:
			select_mode = true
			source_id = 1
			selected_tile = Vector2i(35, 2)

func place_tile(tile_pos: Vector2i) -> void:
	ground.set_cell(tile_pos, source_id, selected_tile)
	preview.erase_cell(tile_pos)
	BuildingManager.get_tiles(ground, selected_tile, preview_tile)
