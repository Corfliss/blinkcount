extends Control

# Necessary constant for the game
const READY_MESSAGE = "Ready?"
const GUESS_MESSAGE = "Guess"
const CORRECT_MESSAGE = "Correct!"
const INCORRECT_MESSAGE = "Incorrect!"
const LOWEST_TENS = 10
const HIGHEST_TENS = 99
const NUMBERS_LIST = 10

# Declare related variable
@onready var label = %RichTextLabel
@onready var input = %Input
var rng = RandomNumberGenerator.new()
var sum = 0
var index = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	label.text = READY_MESSAGE
	var unix_time = Time.get_unix_time_from_system()
	rng.seed = int(unix_time)
	print(rng.seed)

func _input(event):
	
	# Started with detecting ui_accept
	if event.is_action_pressed("ui_accept"):

		# If the index is within the list
		if index < NUMBERS_LIST:
			
			# Generate random number to be added
			var current_number = rng.randi_range(LOWEST_TENS, HIGHEST_TENS)
			sum += current_number
			
			# Display the number
			label.text = str(current_number)
			
			# Increment
			index += 1

		# If it is the same, then make a buffer increment
		elif index == NUMBERS_LIST:
			
			# Buffer increment 
			index += 1
	
	# Detect input release after reaching the end of index
	elif event.is_action_released("ui_accept") and index > NUMBERS_LIST:
		
		# Display the text label
		label.text = GUESS_MESSAGE
		
		# Display the input
		input.visible = true
		input.grab_focus()
		
		# Clear any input just in case
		input.clear()

# The usual process function
func _process(_delta):
	
	# Exit the game instantly
	if Input.is_action_just_released("ui_cancel"):
		get_tree().quit()


func _on_input_text_submitted(new_text):
	# Get the value as int
	var guess = int(new_text)
	
	# Hide the input
	input.visible = false
	

	
	# Decide the result
	if guess == sum:
		label.text = CORRECT_MESSAGE
	else:
		label.text = INCORRECT_MESSAGE
	
	# Reset the everything back
	index = 0
	sum = 0
	
