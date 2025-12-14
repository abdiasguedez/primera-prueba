extends CharacterBody2D

@export var animacion: AnimatedSprite2D
@export var area_2d: Area2D

var _velocidad: float = 100.0
var _velocidad_salto: float = -300.0
var posicion_inicial: Vector2




func _ready():
	# Guardar la posición inicial cuando se crea el personaje
	posicion_inicial = global_position
 

func _physics_process(delta):

	#gravedad
	velocity += get_gravity() * delta

	#salto
	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = _velocidad_salto

	#movimiento lateral
	if Input.is_action_pressed("derecha"):
		velocity.x =_velocidad
		animacion.flip_h = true

	elif Input.is_action_pressed("izquierda"):
		velocity.x =-_velocidad
		animacion.flip_h = false
	else:
		velocity.x =0
	move_and_slide()
	 
	#animacion
	if !is_on_floor():
		animacion.play("saltar")
	elif velocity.x !=0:
		animacion.play("correr")
	else:
		animacion.play("idle")

func morir():
	# Reiniciar la posición del personaje a la posición inicial
	global_position = posicion_inicial
	# Resetear la velocidad para evitar problemas
	velocity = Vector2.ZERO

func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
	
	
	
