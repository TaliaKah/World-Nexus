extends Planet


func set_shader(name, value) -> void:
	self.get_child(0).mesh.material.set_shader_parameter(name, value)

func change_planet_shader() -> void:
	if testrouge == true :
		set_shader("color", Vector3(1,0,0))
		testrouge = false
	else:
		set_shader("color", Vector3(0,0,1))
		testrouge = true

func _ready() -> void:
	set_shader("color", Vector3(2,0.5,2))

func _on_nexus_nexus_entered(nexus_number: Variant) -> void:
	change_planet_shader()
