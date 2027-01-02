# servidor.py <carpeta> <puerto> <MB por segundo> [bytes tras los que se cae]: descargas lentas, para ver el instalador trabajando
import http.server, os, sys, time
d, puerto, v, tope = sys.argv[1], int(sys.argv[2]), float(sys.argv[3]) * 1e6, int(sys.argv[4]) if len(sys.argv) > 4 else 0
dado = 0
class H(http.server.BaseHTTPRequestHandler):
    def do_HEAD(s): s.va(False)
    def do_GET(s): s.va(True)
    def va(s, cuerpo):
        global dado
        p = os.path.join(d, os.path.basename(s.path))
        if not os.path.exists(p): return s.send_error(404)
        s.send_response(200); s.send_header('Content-Length', str(os.path.getsize(p))); s.end_headers()
        if not cuerpo: return
        with open(p, 'rb') as f:
            while b := f.read(65536):
                dado += len(b)
                if tope and dado > tope: os._exit(0)
                s.wfile.write(b); time.sleep(len(b) / v)
http.server.ThreadingHTTPServer(('127.0.0.1', puerto), H).serve_forever()
