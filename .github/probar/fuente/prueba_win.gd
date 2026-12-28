extends Node
## Va adentro de los parches de prueba (10.pck y 11.pck), en el lugar de interfaz/ayuda_control.gd (que principal.gd carga al partir): saca fotos y aprieta «Actualizar».
##   fotos=<carpeta/prefijo> seg=20,40 · baja=1: aprieta «Actualizar» en el aviso
func _ready() -> void:
	var args := {}
	for a in OS.get_cmdline_user_args():
		if "=" in a:
			args[a.get_slice("=", 0)] = a.substr(a.find("=") + 1)
	print("PRUEBA numero=%d base=%d webrtc=%s video=%s" % [Actualiza.numero, Actualiza.base, ClassDB.class_exists("WebRTCLibPeerConnection"), RenderingServer.get_video_adapter_name()])
	var t0 := Time.get_ticks_msec()
	var k := 0
	for s in str(args.get("seg", "20")).split(","):
		while Time.get_ticks_msec() - t0 < float(s) * 1000:
			await get_tree().process_frame
		if args.has("fotos") and DisplayServer.get_name() != "headless":
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_jpg("%s_%d.jpg" % [args.fotos, k], 0.85)
		print("PRUEBA %s s cuadros=%d fase=%s" % [s, Engine.get_frames_drawn(), Juego.s.phase])
		k += 1
	if args.has("baja"):
		var aviso: Node = null
		for h in Actualiza.get_children():
			if h.has_method("_baja"):
				aviso = h
		print("PRUEBA aviso=", aviso != null)
		if aviso:
			aviso._baja()
			while aviso._pide:
				await get_tree().process_frame
			print("PRUEBA quedo: ", aviso._texto.text)
	print("PRUEBA fin")
	get_tree().quit()
