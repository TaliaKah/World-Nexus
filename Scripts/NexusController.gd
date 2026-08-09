extends Planet

class_name Nexus

signal nexus_entered(nexus_number)

const nexus_id = 0


func _on_area_3d_body_entered(body: Node3D) -> void:
	nexus_entered.emit(nexus_id)
