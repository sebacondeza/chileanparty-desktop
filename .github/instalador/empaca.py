# empaca.py <carpeta con juego.7z.*> <base> <nombre> <bytes que ocupa> <url de la descarga>: escribe juego.ini, lo que lee el instalador para saber qué bajar
import glob, hashlib, os, sys
d, base, nombre, ocupa, url = sys.argv[1:]
ps = sorted(glob.glob(os.path.join(d, 'juego.7z.*')))
l = ['[juego]', f'base={base}', f'nombre={nombre}', f'url={url}', f'bytes={sum(map(os.path.getsize, ps))}', f'ocupa={ocupa}', f'partes={len(ps)}', '[partes]']
for i, p in enumerate(ps, 1):
    with open(p, 'rb') as f: l.append(f'{i}={os.path.basename(p)}|{os.path.getsize(p)}|{hashlib.file_digest(f, "sha256").hexdigest()}')
# UTF-16: así Windows lee bien los tildes del nombre
open(os.path.join(d, 'juego.ini'), 'w', encoding='utf-16', newline='\r\n').write('\n'.join(l) + '\n')
