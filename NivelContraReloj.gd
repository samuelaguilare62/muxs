extends Node2D

var username = ""
var token = ""

var tiempo_actual = 0.0
var terminado = false

var supabase_url = "https://wlbwxoqwztnjyrprzrch.supabase.co/rest/v1/users"
var supabase_key = "sb_publishable_146oA0NuxQHa5SgxaYXEjA_Tmzzh2OE"

func _ready():
	cargar_cuenta()
	
	if has_node("Timer"):
		$Timer.wait_time = 0.1

	$Timer.start()

	$CanvasLayer/MensajeFinal.hide()

func completar_nivel():

	if terminado:
		return

	terminado = true

	$Timer.stop()

	$CanvasLayer/MensajeFinal.text = "Tiempo: " + str(tiempo_actual)
	$CanvasLayer/MensajeFinal.show()

	guardar_record(int(tiempo_actual))

func guardar_record(tiempo):

	var http = HTTPRequest.new()
	add_child(http)

	var url = supabase_url + "?select=best_time&username=eq." + username.uri_encode()

	var headers = [
		"apikey: " + supabase_key,
		"Authorization: Bearer " + supabase_key
	]

	http.connect("request_completed", self, "_on_record_obtenido", [tiempo])

	http.request(
		url,
		headers,
		false,
		HTTPClient.METHOD_GET
	)
	
func cargar_cuenta():
	var file = File.new()

	if file.file_exists("user://cuenta.save"):
		file.open("user://cuenta.save", File.READ)

		var data = parse_json(file.get_as_text())

		file.close()

		username = data["username"]
		token = data["token"]

	$Player/JugadorLabel.text = username

func _on_Timer_timeout():

	if terminado:
		return

	tiempo_actual += 0.1

	$inter/TiempoLabel.text = str(round(tiempo_actual * 10) / 10.0) + " s"

func _on_record_obtenido(result, response_code, headers, body, tiempo_nuevo):

	if response_code != 200:
		print("Error obteniendo record")
		return

	var texto = body.get_string_from_utf8()

	var json = JSON.parse(texto)

	if json.error != OK:
		print("Error JSON")
		return

	var datos = json.result

	if datos.size() == 0:
		print("Usuario no encontrado")
		return

	var record_actual = datos[0]["best_time"]

	if record_actual == null:
		record_actual = 0

	if record_actual == 0 or tiempo_nuevo < record_actual:
		actualizar_record(tiempo_nuevo)
	else:
		print("No superó el récord")
func actualizar_record(tiempo):

	var http = HTTPRequest.new()
	add_child(http)

	var url = supabase_url + "?username=eq." + username.uri_encode()

	var headers = [
		"apikey: " + supabase_key,
		"Authorization: Bearer " + supabase_key,
		"Content-Type: application/json"
	]

	var body = {
		"best_time": tiempo
	}

	http.connect("request_completed", self, "_on_record_actualizado")

	http.request(
		url,
		headers,
		false,
		HTTPClient.METHOD_PATCH,
		to_json(body)
	)
	
func _on_record_actualizado(result, response_code, headers, body):

	if response_code == 204:
		print("Nuevo récord guardado")
	else:
		print("Error guardando récord")
		print(body.get_string_from_utf8())
