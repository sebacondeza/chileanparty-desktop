# Arma las imágenes del instalador (a doble tamaño) desde los cuadros del inicio del juego.
from PIL import Image, ImageDraw, ImageFilter, ImageChops
import numpy as np
from fontTools.ttLib import TTFont
P='/mnt/project-files/arte-inicio/'; S='/home/user/chileanparty-desktop/.github/instalador/arte/'; W='/tmp/w/'
cu=[P+'pintado/1-lago-torres-del-paine-4k.jpg',P+'siete-fondos/segun-foto-1-fonda.jpg',P+'pintado/3-fogata-entre-los-moai-4k.jpg',P+'siete-fondos/segun-foto-2-tablero.jpg',P+'pintado/2-atardecer-mano-del-desierto-4k.jpg',P+'siete-fondos/segun-foto-3-micro.jpg',P+'siete-fondos/segun-foto-4-metro.jpg']
for i,f in enumerate(cu): Image.open(f).convert('RGB').resize((1920,1080),Image.LANCZOS).save(S+f'cuadro{i}.jpg',quality=86)
Image.open(W+'logo.webp').convert('RGBA').save(S+'logo.png')
def masc(n,w,h,izq=90,der=230):
  a=Image.open(W+f'brocha{n}.webp').convert('RGBA').split()[3]; k=h/150
  a=a.resize((round(640*k),h),Image.LANCZOS); l,r=round(izq*k),round(der*k); m=Image.new('L',(w,h))
  m.paste(a.crop((l,0,a.width-r,h)).resize((w-l-r,h)),(l,0)); m.paste(a.crop((0,0,l,h)),(0,0)); m.paste(a.crop((a.width-r,0,a.width,h)),(w-r,0)); return m
def pinta(m,claro,oscuro,q=.36,sesgo=.09):
  w,h=m.size; im=Image.new('RGB',(w,h),oscuro); ImageDraw.Draw(im).polygon([(0,0),(w,0),(w,h*(q-sesgo)),(0,h*(q+sesgo))],fill=claro); im.putalpha(m); return im
b=masc(1,560,150)
pinta(b,'#e2452f','#b3222c').save(S+'boton.png'); pinta(b,'#ff6a4a','#d22f36').save(S+'boton_h.png'); pinta(b,'#5a5f7c','#454a66').save(S+'boton_no.png')
t=masc(2,1800,64,60,260)
pinta(t,'#ffe36b','#f5b301',.4,0).save(S+'barra.png'); pinta(t,'#2b3268','#20264f',.4,0).save(S+'barra_f.png')
# franja de abajo con el borde de arriba pintado a brocha
H=360; rng=np.random.default_rng(7); x=np.arange(1920)
def suave(n): return np.interp(x,np.linspace(0,1920,n),rng.normal(size=n))
borde=34+(x/1920-.5)*-36+suave(14)*5+suave(90)*2
y=np.arange(H)[:,None]; al=np.clip((y-borde)/2.2,0,1)
for k in range(46): # pelos sueltos de la brocha
  x0=rng.integers(-200,1800); l=rng.integers(120,520); yy=rng.uniform(-13,-1); g=rng.uniform(.8,2.4)
  u=np.clip((x-x0)/l,0,1); on=(x>x0)&(x<x0+l); d=np.abs(y-(borde+yy))
  al=np.maximum(al,np.where(on,np.clip(g*np.sin(u*np.pi)**.5-d,0,1),0))
c=np.zeros((H,1920,4),np.uint8); c[...,:3]=np.array([10,13,44]); c[...,3]=(al*250).astype(np.uint8); Image.fromarray(c).save(S+'franja.png')
for n,on in (('marca_si',1),('marca_no',0)):
  im=Image.new('RGBA',(176,176)); d=ImageDraw.Draw(im); d.rounded_rectangle((12,12,163,163),30,fill='#ffd21a' if on else '#1a2158',outline='#ffd21a' if on else '#8d95cf',width=12)
  if on: d.line([(46,90),(78,122),(132,56)],fill='#0a0d2c',width=24,joint='curve')
  im.resize((44,44),Image.LANCZOS).save(S+n+'.png')
t=TTFont(W+'bangers-latin-400-normal.woff2'); t.flavor=None; t.save(S+'bangers.ttf')
t=TTFont(W+'nunito-latin-700-normal.woff2'); t.flavor=None
for r in t['name'].names:
  if r.nameID in (1,16): r.string='Nunito CP'
  elif r.nameID in (2,17): r.string='Regular'
  elif r.nameID==4: r.string='Nunito CP'
  elif r.nameID==6: r.string='NunitoCP'
t['OS/2'].usWeightClass=400; t['OS/2'].fsSelection=64; t['head'].macStyle=0; t.save(S+'nunito.ttf')
print([c for c in '…·¡¿«»' if ord(c) not in t.getBestCmap()], 'fvar' in t)
# vista rápida
v=Image.open(S+'cuadro0.jpg').convert('RGBA'); f=Image.new('RGBA',(1920,1200),'#0a0d2c'); f.paste(v,(0,0))
for n,p in (('franja',(0,840)),('logo',(40,20)),('boton',(40,960)),('barra_f',(60,1120)),('marca_si',(660,1040))):
  i=Image.open(S+n+'.png'); f.alpha_composite(i.crop((0,0,i.width,min(i.height,1200-p[1]))),p)
f.convert('RGB').resize((960,600)).save(W+'v.jpg')
