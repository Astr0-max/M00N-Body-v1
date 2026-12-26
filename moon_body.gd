extends CharacterBody2D

# M00N's movement speed
@export var speed = 150.0

# Wandering behavior
var direction_time = 0.0
var move_timer = 0.0
var current_direction = Vector2.RIGHT

# Animation
var anim_timer = 0.0

func _ready():
	# Set up physics process mode for smooth wandering
	direction_time = randf_range(1.0, 3.0)
	move_timer = direction_time
	current_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()

func _physics_process(delta):
	# Wandering AI - change direction periodically
	move_timer -= delta
	if move_timer <= 0:
		direction_time = randf_range(1.0, 3.0)
		move_timer = direction_time
		# Pick a new random direction
		current_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	
	# Move M00N in current direction
	velocity = current_direction * speed
	move_and_slide()
	
	# Keep M00N on screen bounds (optional - remove if you want free roaming)
	# var screen_size = get_viewport_rect().size
	# position.x = clamp(position.x, 0, screen_size.x - bounding_width)
	# position.y = clamp(position.y, 0, screen_size.y - bounding_height)

func _process(delta):
	# Simple animation timer
	anim_timer += delta
	if anim_timer > 0.1:
		anim_timer = 0
		# Could toggle animation frames here
