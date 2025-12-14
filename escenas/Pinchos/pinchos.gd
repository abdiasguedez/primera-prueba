extends Area2D

func _ready():
	# Conectar la señal cuando algo entra al área
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Verificar si el cuerpo es el jugador
	if body.name == "Personaje":
		# Matar al jugador
		body.morir()
