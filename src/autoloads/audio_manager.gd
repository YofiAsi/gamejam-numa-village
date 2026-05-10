extends Node

@onready var lumber_jack: Node = $LumberJack
@onready var lumber_jack1: AudioStreamPlayer = $LumberJack/AudioStreamPlayer
@onready var lumber_jack2: AudioStreamPlayer = $LumberJack/AudioStreamPlayer2
@onready var lumber_jack3: AudioStreamPlayer = $LumberJack/AudioStreamPlayer3
@onready var gatherer: Node = $Gatherer
@onready var gatherer1: AudioStreamPlayer = $Gatherer/AudioStreamPlayer
@onready var gatherer2: AudioStreamPlayer = $Gatherer/AudioStreamPlayer2
@onready var gatherer3: AudioStreamPlayer = $Gatherer/AudioStreamPlayer3
@onready var gatherer4: AudioStreamPlayer = $Gatherer/AudioStreamPlayer4
@onready var gatherer5: AudioStreamPlayer = $Gatherer/AudioStreamPlayer5
@onready var fighter: Node = $Fighter
@onready var fighter1: AudioStreamPlayer = $Fighter/AudioStreamPlayer
@onready var fighter2: AudioStreamPlayer = $Fighter/AudioStreamPlayer2
@onready var fighter3: AudioStreamPlayer = $Fighter/AudioStreamPlayer3
@onready var fighter4: AudioStreamPlayer = $Fighter/AudioStreamPlayer4
@onready var miner: Node = $Miner
@onready var miner1: AudioStreamPlayer = $Miner/AudioStreamPlayer
@onready var miner2: AudioStreamPlayer = $Miner/AudioStreamPlayer2
@onready var miner3: AudioStreamPlayer = $Miner/AudioStreamPlayer3
@onready var miner4: AudioStreamPlayer = $Miner/AudioStreamPlayer4
@onready var archer: Node = $Archer
@onready var archer1: AudioStreamPlayer = $Archer/AudioStreamPlayer
@onready var archer2: AudioStreamPlayer = $Archer/AudioStreamPlayer2
@onready var archer3: AudioStreamPlayer = $Archer/AudioStreamPlayer4
@onready var sfx: Node = $SFX

var char_sounds: Dictionary

@onready var main_song: AudioStreamPlayer = $Music/MainSong
@onready var scroll: AudioStreamPlayer = $SFX/Scroll
@onready var unlock: AudioStreamPlayer = $SFX/Unlock
@onready var char_select: AudioStreamPlayer = $SFX/CharSelect
@onready var pause: AudioStreamPlayer = $SFX/Pause


func _ready() -> void:
	call_deferred("update_char_sounds")

func update_char_sounds() -> void:
	char_sounds = {
		"lumberjack": [lumber_jack1, lumber_jack2, lumber_jack3],
		"gatherer": [gatherer1, gatherer2, gatherer3, gatherer4, gatherer5],
		"fighter": [fighter1, fighter2, fighter3, fighter4,],
		"miner": [miner1, miner2, miner3, miner4,],
		"archer": [archer1, archer2, archer3]
	}

func play_character(char_name: String) -> void:
	var array: Array = char_sounds[char_name]
	var player: AudioStreamPlayer = array.pick_random()
	player.bus = "SFX"
	player.play()
