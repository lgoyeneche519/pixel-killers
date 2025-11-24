extends Node

@onready var CoinSound = $CoinSound
@onready var JumpSound = $JumpSound
@onready var game_sound: AudioStreamPlayer = $GameSound


func _ready():
	if !game_sound.playing:
		game_sound.play()
