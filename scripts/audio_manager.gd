extends Node

var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer

const MUSIC = preload("res://assets/BackgroundMusic.mp3")
const GUNSHOT = preload("res://assets/GunShooting.mp3")

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	
	var loop_music = MUSIC.duplicate()
	loop_music.loop = true
	music_player.stream = loop_music
	music_player.play()
	
	sfx_player = AudioStreamPlayer.new()
	add_child(sfx_player)


func play_gunshot():
	sfx_player.stream = GUNSHOT
	sfx_player.play()
