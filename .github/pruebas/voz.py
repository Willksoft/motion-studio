"""Subtítulos desde una voz con el programa recién instalado, en un Windows sin las bibliotecas de Visual C++ y sin CapCut: python voz.py <motion-studio-mcp.exe>"""
import glob, json, os, shutil, subprocess, sys, time
M = sys.argv[1]; A = os.environ['LOCALAPPDATA']+r'\CapCut\Apps\9.9.0'; os.makedirs(A, exist_ok=True)
subprocess.run('gh release download latest -R BtbN/FFmpeg-Builds -p ffmpeg-master-latest-win64-lgpl.zip -O ff.zip && tar -xf ff.zip', shell=True, check=True); shutil.copy(glob.glob('ffmpeg-*/bin/ffmpeg.exe')[0], A+r'\ffmpeg.exe')      # el lector de video, donde lo pone CapCut
subprocess.run(['powershell', '-NoProfile', '-Command', f"Add-Type -AssemblyName System.Speech;$v=New-Object System.Speech.Synthesis.SpeechSynthesizer;$v.SetOutputToWaveFile('{os.getcwd()}\\voz.wav');$v.Speak('Hello everyone. Today I will show you how to add captions to your video.');$v.Dispose()"], check=True)
# las máquinas de GitHub llevan muchos programas en el PATH que prestan esas bibliotecas; una computadora normal no
def presta(P): return [f'{d}\\{n}.dll' for d in P if d for n in ('msvcp140', 'vcomp140') if os.path.exists(f'{d}\\{n}.dll')]
print('las prestaba el PATH:', presta(os.environ['PATH'].split(';'))); os.environ['PATH'] = r'C:\Windows\System32;C:\Windows;C:\Windows\System32\Wbem;C:\Windows\System32\WindowsPowerShell\v1.0'; print('ahora:', presta(os.environ['PATH'].split(';')), flush=True)
def usa(_h, **a):
    p = subprocess.Popen([M], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, encoding='utf8'); r = {}; t = time.time()
    for m in ({'id': 1, 'method': 'initialize', 'params': {'protocolVersion': '2025-06-18', 'capabilities': {}, 'clientInfo': {'name': 'prueba', 'version': '1'}}}, {'method': 'notifications/initialized'}, {'id': 2, 'method': 'tools/call', 'params': {'name': _h, 'arguments': a}}): p.stdin.write(json.dumps({'jsonrpc': '2.0', **m})+'\n'); p.stdin.flush()
    while time.time()-t < 200 and r.get('id') != 2:
        l = p.stdout.readline()
        if not l: break
        r = json.loads(l)
    p.kill(); r = r.get('result') or r; return not r.get('isError'), next((c['text'] for c in r.get('content') or [] if c.get('type') == 'text'), str(r)[:400])
for _ in range(6):
    k, t = usa('capcut_captions', file=os.getcwd()+r'\voz.wav', download=True)
    if 'escuchando' not in t: break
ok = k and 'captions' in t.lower() and 'video' in t.lower(); print('ok ' if ok else 'MAL', 'subtítulos desde una voz', t[:500].replace('\n', ' ')); sys.exit(not ok)
