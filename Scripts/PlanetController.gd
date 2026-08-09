extends Node3D

class_name Planet

var testrouge = true

func change_planete() -> void:
	if testrouge == true :
		testrouge = false
	else:
		testrouge = true

func _on_nexus_nexus_entered(nexus_number: Variant) -> void:
	change_planete()
