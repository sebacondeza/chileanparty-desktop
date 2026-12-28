#!/bin/bash
# armar.sh <base> <numero> <repo del juego>: arma los dos parches de prueba para un juego con esa base
set -e
cd "$(dirname "$0")"; b=$1; n=$2
for k in 1 2; do
	t=$(mktemp -d); mkdir -p "$t/interfaz"; cp fuente/prueba_win.gd "$t"; cp fuente/ayuda_control.gd.remap "$t/interfaz/"; echo "{\"base\": $b, \"numero\": $((n + k)), \"nombre\": \"de mentira $k\"}" > "$t/version.json"
	mkdir -p "$t.p"; printf 'config_version=5\n' > "$t.p/project.godot"; cp "$3/herramientas/parche.gd" "$t.p/"
	"${GODOT:-godot}" --headless --path "$t.p" --script res://parche.gd -- "$t" "$PWD/$((9 + k)).pck"
done
echo "{\"base\": $b, \"numero\": $((n + 1))}" > 10.json
echo "{\"numero\": $((n + 2)), \"nombre\": \"de mentira 2\", \"novedades\": \"Prueba de la actualización.\", \"parche\": {\"base\": $b, \"url\": \"http://localhost:8000/11.pck\", \"sha256\": \"$(sha256sum 11.pck | cut -d' ' -f1)\", \"bytes\": $(stat -c %s 11.pck)}}" > version.json
