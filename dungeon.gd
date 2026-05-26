extends Node2D

const GRID_SIZE = 12
var dungeon_grid := []
var rooms := []

@export var start_room = preload("res://start_room.tscn")
@export var double_room = preload("res://main_room.tscn")
@export var other_room = preload("res://other_room.tscn")
@export var default_room = preload("res://default_room.tscn")
@export var boss_room = preload("res://boss_room.tscn")
@export var room_count: int = 30

func _ready() -> void:
	randomize()
	# Make a grid to be used for this level
	dungeon_grid = create_empty_grid(GRID_SIZE)
	
	# Place the rooms... duh.
	place_rooms()
	
	# Now 
	spawn_rooms()
	

# Create 2d array for dungeon layout
func create_empty_grid(size: int) -> Array:
	var grid = []
	for x in range(size):
		var row = []
		for y in range(size):
			row.append(null)
		grid.append(row)
		#grid.append([])
		#for y in size:
			#grid[x].append([]) 
	return grid

# Grid example output:
#[[<null>, <null>, <null>, <null>, <null>],
 #[<null>, <null>, <null>, <null>, <null>],
 #[<null>, <null>, <null>, <null>, <null>],
 #[<null>, <null>, <null>, <null>, <null>],
 #[<null>, <null>, <null>, <null>, <null>]]

#func place_rooms() -> void:
	#var start_x = int(GRID_SIZE / 2)
	#var start_y = int(GRID_SIZE / 2)
	#dungeon_grid[start_x][start_y] = start_room
	#
	#for i in room_count:
		#var x = randi() % GRID_SIZE
		#var y = randi() % GRID_SIZE
		## Check if cell has anything
		#if not dungeon_grid[x][y]:
			## if empty, randomly select a room to place here
			#dungeon_grid[x][y] = main_room if randi() % 2 == 0 else other_room
	#"metadata/connections_because_jake"
	## Like a BOSS room
	#dungeon_grid[GRID_SIZE - 1][GRID_SIZE - 1] = boss_room
	
func place_rooms() -> void:
	var start_x = int(GRID_SIZE / 2)
	var start_y = int(GRID_SIZE / 2)
	dungeon_grid[start_x][start_y] = start_room
	dungeon_grid[start_x][start_y + 1] = "RESERVED"
	
	# Keep a list of rooms with available neighbors.
	var available_positions = [Vector2(start_x, start_y)]
	
	# List of possible directions for room to be placed.
	var directions = [
		#Vector2(0, -1),	# Up
		#Vector2(0, 1), 	# Down
		Vector2(-1, 0),	# Left
		Vector2(1, 0)	# Right
	]
	
	# Start adding rooms
	for i in room_count:
		# Find a position with a neighbor
		var current_pos = available_positions[randi() % available_positions.size()]
		
		# Add double height rooms with 33.3333333% Chance.
		# Improve logic here to account for more rooms.
		var room_type = double_room if randi() % 5 == 0 else default_room
		
		# Check for valid neighbor position
		var new_pos = get_random_adjacent_position(current_pos, directions, room_type.instantiate())
		if new_pos != null:
			
			# Place the room in the grid
			dungeon_grid[new_pos.x][new_pos.y] = room_type
			
			# Reserve space for second level
			if room_type == double_room:
				# Block the space below the initial tile so that nothing gets placed there.
				dungeon_grid[new_pos.x][new_pos.y + 1] = "RESERVED"
			
			# Add new positions to list of available
			available_positions.append(new_pos)
			
	# Like a BOSS room
	dungeon_grid[GRID_SIZE - 1][GRID_SIZE - 1] = boss_room
	
func get_random_adjacent_position(pos: Vector2, directions: Array, room_type):
	var shuffled_directions = room_type[$DefaultRoom]
	print(shuffled_directions)
	#if room_type == double_room:
		#var double_dir: Array = [Vector2(1, 1), Vector2(1, -1)]
		#shuffled_directions.append_array(double_dir)
	shuffled_directions.shuffle() # Randomize directions
	for dir in shuffled_directions:
		var new_pos = pos + dir
		
		# Make sure the selected pos is in grid and empty.
		if is_within_grid(new_pos) and dungeon_grid[new_pos.x][new_pos.y] == null:
			if room_type == double_room and not validate_double_height(new_pos):
				continue # Skip if it doesn't fit.
				
			return new_pos
			
	return null
	
func is_within_grid(pos: Vector2) -> bool:
	return pos.x >= 0 and pos.x < GRID_SIZE and pos.y >= 0 and pos.y < GRID_SIZE

# Validate space for double height.
func validate_double_height(pos: Vector2) -> bool:
	var below_pos = pos + Vector2(0, 1)
	return is_within_grid(below_pos) and dungeon_grid[below_pos.x][below_pos.y] == null
#Spawn rooms in
func spawn_rooms() -> void:
	for x in GRID_SIZE:
		for y in GRID_SIZE:
			var room_scene = dungeon_grid[x][y]
			if room_scene is Object: # reserved means RESERVED!!!!
				#print(room_scene)
				var room_instance = room_scene.instantiate()
				add_child(room_instance)
				room_instance.position = Vector2(x * 20, y * 20)
