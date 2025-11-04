extends VBoxContainer


func _on_save_button_pressed() -> void:
	Save.save_to_disk()


func _on_load_button_pressed() -> void:
	Save.load_from_disk()


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
	Game.coin_count = 0


func _on_add_coin_button_pressed() -> void:
	Game.coin_count += 1
