class_name HitSparks
## Faíscas, parafusos e luz de impacto provisórios: cubinhos emissivos sem textura, que já
## combinam com o filtro retrô.

const LIFETIME := 1.0

static var _materials := {}


static func spawn(parent: Node, at: Vector3, count: int, color: Color, light_energy := 0.0, debris := 0) -> void:
	if parent == null or not parent.is_inside_tree():
		return
	var root := Node3D.new()
	parent.add_child(root)
	root.global_position = at
	if count > 0:
		root.add_child(_burst(count, color, 0.07, 10.0, 0.3, true))
	if debris > 0:
		root.add_child(_burst(debris, Color(0.38, 0.35, 0.3), 0.12, 7.0, 0.8, false))
	if light_energy > 0.0:
		# Luz como sinal: todo impacto forte ilumina o cenário em volta por um instante.
		var light := OmniLight3D.new()
		light.light_color = color
		light.light_energy = light_energy
		light.omni_range = 5.0
		root.add_child(light)
		root.create_tween().tween_property(light, "light_energy", 0.0, 0.12)
	root.get_tree().create_timer(LIFETIME).timeout.connect(root.queue_free)


static func _burst(amount: int, color: Color, size: float, speed: float, lifetime: float, glow: bool) -> CPUParticles3D:
	var particles := CPUParticles3D.new()
	particles.amount = amount
	particles.one_shot = true
	particles.explosiveness = 1.0
	particles.lifetime = lifetime
	particles.direction = Vector3.UP
	particles.spread = 180.0
	particles.initial_velocity_min = speed * 0.4
	particles.initial_velocity_max = speed
	particles.gravity = Vector3(0.0, -22.0, 0.0)
	particles.scale_amount_min = 0.5
	particles.scale_amount_max = 1.3
	var mesh := BoxMesh.new()
	mesh.size = Vector3.ONE * size
	mesh.material = _material(color, glow)
	particles.mesh = mesh
	particles.emitting = true
	return particles


static func _material(color: Color, glow: bool) -> StandardMaterial3D:
	var key := "%s_%s" % [color.to_html(), glow]
	if not _materials.has(key):
		var material := StandardMaterial3D.new()
		material.albedo_color = color
		if glow:
			material.emission_enabled = true
			material.emission = color
			material.emission_energy_multiplier = 3.0
		_materials[key] = material
	return _materials[key]
