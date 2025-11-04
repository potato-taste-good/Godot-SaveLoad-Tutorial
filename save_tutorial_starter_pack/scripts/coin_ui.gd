extends HBoxContainer
class_name CoinUI

@onready var coin_label: Label = %CoinLabel

func _ready() -> void:
	_update()
	Game.coin_changed.connect(_update)

func _update():
	coin_label.text = str(Game.coin_count)
