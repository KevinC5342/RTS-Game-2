extends Node2D

var used_tiles: Array[Vector2i] = []

func get_tiles(layer: TileMapLayer, selected_tile: Vector2i, tile_pos: Vector2i) -> void:
	var source_id := layer.get_cell_source_id(tile_pos)
	if source_id == -1:
		return
		
	var atlas_tile := layer.tile_set.get_source(source_id) as TileSetAtlasSource
	if not atlas_tile:
		return
		
	var tile_size := atlas_tile.get_tile_size_in_atlas(selected_tile)
	
	for j in range(tile_size.y):
		for i in range(tile_size.x):
			var tile := tile_pos + Vector2i(i, j)
			if tile not in used_tiles:
				used_tiles.append(tile)

func remove_tiles(layer: TileMapLayer, tile_pos: Vector2i) -> void:
	var source_id := layer.get_cell_source_id(tile_pos)
	if source_id == -1:
		return
		
	var atlas_coords := layer.get_cell_atlas_coords(tile_pos)
	var atlas_tile := layer.tile_set.get_source(source_id) as TileSetAtlasSource
	var tile_size := Vector2i.ONE
	
	if atlas_tile:
		tile_size = atlas_tile.get_tile_size_in_atlas(atlas_coords)
		
	for j in range(tile_size.y):
		for i in range(tile_size.x):
			used_tiles.erase(tile_pos + Vector2i(i, j))
			
	layer.erase_cell(tile_pos)
