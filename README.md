<p><picture><source media="(prefers-color-scheme: dark)" srcset="logo-oscuro.svg"><img src="logo.svg" alt="Motion Studio" width="320"></picture></p>

Motion graphics editables para CapCut, desde el programa o con tu IA.

Este es el conector para Claude, Cursor, VS Code, Codex, Gemini y cualquier IA que acepte MCP: le dices qué video quieres y lo crea en CapCut.

**[Web y precios](https://motionstudio.willksoft.dev)** · **[Descargar](https://github.com/Willksoft/motion-studio/releases/latest)** · **[Docs](docs/README.md)** · **[Muestras](#muestras)**

<!-- videos: lo escribe readme.py -->
<p><a href="https://motionstudio.willksoft.dev/v/showreel.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/showreel.webp" alt="Showreel de Motion Studio" width="100%"></a></p>

Pulsa cualquier video para verlo completo. El de arriba tiene música.

### Así es por dentro

<p><a href="https://motionstudio.willksoft.dev/v/recorrido.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/recorrido.webp" alt="Recorrido por los módulos del programa" width="100%"></a></p>

### Aprende en un minuto

<table>
<tr><td align="center"><a href="https://motionstudio.willksoft.dev/v/tutorial1.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/tutorial1.webp" alt="Tu primer texto animado" width="420"></a><br>Tu primer texto animado</td><td align="center"><a href="https://motionstudio.willksoft.dev/v/tutorial2.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/tutorial2.webp" alt="Un carrusel con tus fotos" width="420"></a><br>Un carrusel con tus fotos</td></tr>
</table>

### Pídeselo a tu IA

<p><a href="https://motionstudio.willksoft.dev/v/ia.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/ia.webp" alt="Un flyer en tres formatos, un diseño de Photoshop animado, subtítulos y un reel" width="100%"></a></p>

Un flyer para tu evento, tu diseño de Photoshop en movimiento, subtítulos para tu grabación o un reel con tus fotos.

### Montajes

<table>
<tr><td align="center"><a href="https://motionstudio.willksoft.dev/v/autos.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/autos.webp" alt="Rampas de velocidad" width="260"></a><br>Rampas de velocidad</td><td align="center"><a href="https://motionstudio.willksoft.dev/v/cuadricula.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/cuadricula.webp" alt="Montaje en cuadrícula" width="260"></a><br>Montaje en cuadrícula</td><td align="center"><a href="https://motionstudio.willksoft.dev/v/subtitulos.mp4"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/vistas/subtitulos.webp" alt="Subtítulos de reel" width="260"></a><br>Subtítulos de reel</td></tr>
</table>

<!-- fin videos -->

## Instalar

Necesitas Windows 10 u 11 de 64 bits y [CapCut de escritorio](https://www.capcut.com/tools/desktop-video-editor). En Mac con chip Apple (M1 o posterior) y macOS 13 o posterior hay una beta: `curl -fsSL https://motionstudio.willksoft.dev/instalar.sh | bash`

Pega esto en Claude Code:

```
Instala Motion Studio desde https://github.com/Willksoft/motion-studio
```

O ejecuta esto en PowerShell:

```powershell
powershell -c "irm https://motionstudio.willksoft.dev/instalar.ps1 | iex"
```

[Más formas de instalarlo](docs/instalar.md)

## Docs

- [Instalar y empezar](docs/instalar.md)
- [Tutoriales](docs/tutoriales.md)
- [Usarlo con Claude](docs/claude.md)
- [Todo lo que hace con Claude](https://motionstudio.willksoft.dev/claude)
- [Referencias para la IA](docs/referencias.md): los videos cuadro a cuadro y las miniaturas con su nombre
- [Preguntas y problemas](docs/problemas.md)

## Gratis y Pro

La versión gratis trae 324 elementos y sonidos. Pro incluye los 1.901, las plantillas y los videos a medida, en 2 computadoras: $49.99 una sola vez o $9.99 al mes. Hasta el 24 de enero de 2027, el plan mensual cuesta $4.99 y conservas ese precio mientras no canceles. [Ver precios](https://motionstudio.willksoft.dev/#precios)

## Pasos para el asistente (Claude, Cursor, Codex, Gemini…)

Si alguien te pasó este enlace para instalar Motion Studio:

1. Comprueba que está en Windows (en un Mac con chip Apple, la beta se instala con `curl -fsSL https://motionstudio.willksoft.dev/instalar.sh | bash`) y cuéntale qué se va a instalar: el programa (unos 160 MB, solo para su usuario, sin permisos de administrador y todavía sin firma digital) y el conector, que se añade a los programas con IA que tenga.
2. Con su sí, ejecuta `powershell -c "irm https://motionstudio.willksoft.dev/instalar.ps1 | iex"` (límite de 10 minutos). [El script está aquí](instalar.ps1) para que lo revises. Si no quiere el conector en sus otros programas, define antes `MOTION_SIN_IA=1`.
3. Para ver cómo son los videos y los elementos, mira [docs/referencias.md](docs/referencias.md).
4. Lee [skills/motion-studio/SKILL.md](skills/motion-studio/SKILL.md) y síguelo. Hasta que se cargue el conector en una sesión nueva, puedes usar la consola que explica.

<!-- colecciones: lo escribe readme.py -->
## Muestras

118 de los 1.901 elementos. Se pueden cambiar los textos, los colores, las fotos y los tiempos.

### Textos

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/minimal.webp" alt="Minimal" width="210"><br>Minimal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/innova.webp" alt="Innovador" width="210"><br>Innovador</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/k_enfoca.webp" alt="Aparece desde el desenfoque" width="210"><br>Aparece desde el desenfoque</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tx_circulo.webp" alt="En círculo" width="210"><br>En círculo</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tx_n142.webp" alt="Mezcla 142" width="210"><br>Mezcla 142</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/oro.webp" alt="Oro puro" width="210"><br>Oro puro</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/foto_texto.webp" alt="Foto dentro del texto" width="210"><br>Foto dentro del texto</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/movimiento.webp" alt="Movimiento" width="210"><br>Movimiento</td></tr>
</table>

### Subtítulos

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_mezcla.webp" alt="Palabra pequeña y frase gigante" width="210"><br>Palabra pequeña y frase gigante</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_firma.webp" alt="Firma sobre la palabra" width="210"><br>Firma sobre la palabra</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_impacto.webp" alt="Golpe a pantalla completa" width="210"><br>Golpe a pantalla completa</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_marcador.webp" alt="Palabra marcada" width="210"><br>Palabra marcada</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_apilada.webp" alt="Bloque apilado" width="210"><br>Bloque apilado</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_tiras.webp" alt="Tiras de papel" width="210"><br>Tiras de papel</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_letras.webp" alt="Letras que rebotan" width="210"><br>Letras que rebotan</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_cursiva.webp" alt="Fina y cursiva" width="210"><br>Fina y cursiva</td></tr>
</table>

### Carruseles

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/carrusel3d.webp" alt="Carrusel 3D" width="210"><br>Carrusel 3D</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_ruleta.webp" alt="Ruleta" width="210"><br>Ruleta</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_abanico.webp" alt="Mano de cartas" width="210"><br>Mano de cartas</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_anillo.webp" alt="Anillo 3D" width="210"><br>Anillo 3D</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_pila.webp" alt="Pila en profundidad" width="210"><br>Pila en profundidad</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/polaroid.webp" alt="Polaroid" width="210"><br>Polaroid</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/pila.webp" alt="Pila que se reparte" width="210"><br>Pila que se reparte</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/desliza.webp" alt="Deslizar con el dedo" width="210"><br>Deslizar con el dedo</td></tr>
</table>

### Redes

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_ig_perfil.webp" alt="Perfil de Instagram" width="210"><br>Perfil de Instagram</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_ig_post.webp" alt="Publicación de Instagram" width="210"><br>Publicación de Instagram</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_tt_video.webp" alt="Video de TikTok (Para ti)" width="210"><br>Video de TikTok (Para ti)</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_yt_canal.webp" alt="Canal de YouTube" width="210"><br>Canal de YouTube</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_wa_estado.webp" alt="Estado de WhatsApp" width="210"><br>Estado de WhatsApp</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_x_post.webp" alt="Publicación de X" width="210"><br>Publicación de X</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_th_post.webp" alt="Publicación de Threads" width="210"><br>Publicación de Threads</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_ig_carrusel.webp" alt="Carrusel de Instagram" width="210"><br>Carrusel de Instagram</td></tr>
</table>

### IA

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_chatgpt.webp" alt="Chat con ChatGPT" width="210"><br>Chat con ChatGPT</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_claude.webp" alt="Chat con Claude" width="210"><br>Chat con Claude</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_gemini.webp" alt="Chat con Gemini" width="210"><br>Chat con Gemini</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_grok.webp" alt="Chat con Grok" width="210"><br>Chat con Grok</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_perplexity.webp" alt="Chat con Perplexity" width="210"><br>Chat con Perplexity</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_voz_chatgpt.webp" alt="Voz de ChatGPT" width="210"><br>Voz de ChatGPT</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_terminal_claude.webp" alt="Claude Code en la terminal" width="210"><br>Claude Code en la terminal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ia_editor.webp" alt="Editor de código con agente" width="210"><br>Editor de código con agente</td></tr>
</table>

### Música

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ps_sp_ahora.webp" alt="Reproductor de Spotify" width="210"><br>Reproductor de Spotify</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_am_letra.webp" alt="Letra en Apple Music" width="210"><br>Letra en Apple Music</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_yt_ahora.webp" alt="Reproductor de YouTube Music" width="210"><br>Reproductor de YouTube Music</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_sp_inicio.webp" alt="Inicio de Spotify" width="210"><br>Inicio de Spotify</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_sc_ahora.webp" alt="Reproductor de SoundCloud" width="210"><br>Reproductor de SoundCloud</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_sh_escucha.webp" alt="Shazam reconoce una canción" width="210"><br>Shazam reconoce una canción</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_td_ahora.webp" alt="Reproductor de Tidal" width="210"><br>Reproductor de Tidal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mu_resumen.webp" alt="Tu año en música" width="210"><br>Tu año en música</td></tr>
</table>

### Interfaces

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/precio.webp" alt="Tarjeta de precio" width="210"><br>Tarjeta de precio</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/neon3.webp" alt="Tarjetas de neón" width="210"><br>Tarjetas de neón</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/u_bento.webp" alt="Panel de tarjetas (bento)" width="210"><br>Panel de tarjetas (bento)</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/rc_compara.webp" alt="Antes contra ahora" width="210"><br>Antes contra ahora</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/bt_cristal.webp" alt="Cristal de color" width="210"><br>Cristal de color</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_carpeta.webp" alt="Carpeta de cristal" width="210"><br>Carpeta de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/interruptor.webp" alt="Interruptor" width="210"><br>Interruptor</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/antes.webp" alt="Antes y después" width="210"><br>Antes y después</td></tr>
</table>

### Chats

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_lq_whatsapp.webp" alt="Cristal líquido · WhatsApp" width="210"><br>Cristal líquido · WhatsApp</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_s_liquido.webp" alt="Mensajes de cristal líquido" width="210"><br>Mensajes de cristal líquido</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_voz_c.webp" alt="Nota de voz de cristal" width="210"><br>Nota de voz de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_encuesta_c.webp" alt="Encuesta en el chat de cristal" width="210"><br>Encuesta en el chat de cristal</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_reaccion_c.webp" alt="Reaccionar a un mensaje de cristal" width="210"><br>Reaccionar a un mensaje de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_venta_c.webp" alt="Venta por chat de cristal" width="210"><br>Venta por chat de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_vi_mensajes.webp" alt="Vidrio esmerilado · Mensajes" width="210"><br>Vidrio esmerilado · Mensajes</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_m_holo.webp" alt="Chat holográfico" width="210"><br>Chat holográfico</td></tr>
</table>

### Cristal

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_boton.webp" alt="Botón de cristal" width="210"><br>Botón de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_interruptor.webp" alt="Interruptor de cristal" width="210"><br>Interruptor de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_clima.webp" alt="Reloj y clima" width="210"><br>Reloj y clima</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_volumen.webp" alt="Control deslizante" width="210"><br>Control deslizante</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/bd_aviso.webp" alt="Aviso de cristal" width="210"><br>Aviso de cristal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_cristal.webp" alt="Orbe de asistente" width="210"><br>Orbe de asistente</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_cara.webp" alt="Orbe con ojos" width="210"><br>Orbe con ojos</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_voz.webp" alt="Orbe que escucha" width="210"><br>Orbe que escucha</td></tr>
</table>

### Datos

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/contador.webp" alt="Contador" width="210"><br>Contador</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dona.webp" alt="Anillo de porcentaje" width="210"><br>Anillo de porcentaje</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_barras.webp" alt="Panel de luz con barras" width="210"><br>Panel de luz con barras</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_rejilla.webp" alt="Días que se encienden" width="210"><br>Días que se encienden</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_doble.webp" alt="Tarjeta doble de resultados" width="210"><br>Tarjeta doble de resultados</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/is_bolsa.webp" alt="Acción que sube" width="210"><br>Acción que sube</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/is_clima.webp" alt="Sol por horas" width="210"><br>Sol por horas</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/cl_rango.webp" alt="Elegir fechas" width="210"><br>Elegir fechas</td></tr>
</table>

### Mapas

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_ruta.webp" alt="Ruta hasta tu casa" width="210"><br>Ruta hasta tu casa</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_pin.webp" alt="Aquí estamos" width="210"><br>Aquí estamos</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_3d.webp" alt="Ciudad en perspectiva" width="210"><br>Ciudad en perspectiva</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_mundo.webp" alt="Conexiones por el mundo" width="210"><br>Conexiones por el mundo</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_sedes.webp" alt="Dónde estamos" width="210"><br>Dónde estamos</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_globo.webp" alt="Globo que gira" width="210"><br>Globo que gira</td></tr>
</table>

### Fondos

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_11.webp" alt="11 Mango" width="210"><br>11 Mango</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_21.webp" alt="21 Granada" width="210"><br>21 Granada</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_41.webp" alt="41 Patriota" width="210"><br>41 Patriota</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_51.webp" alt="51 Turquesa" width="210"><br>51 Turquesa</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fu_colina.webp" alt="Colina de luz" width="210"><br>Colina de luz</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fu_anillo.webp" alt="Arco encendido" width="210"><br>Arco encendido</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/f_flechas.webp" alt="Pliegues en flecha" width="210"><br>Pliegues en flecha</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/aurora.webp" alt="Aurora" width="210"><br>Aurora</td></tr>
</table>

### Transiciones

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_fuga.webp" alt="Fuga de luz" width="210"><br>Fuga de luz</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_panal.webp" alt="Panal" width="210"><br>Panal</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_cuad_espiral.webp" alt="Cuadrícula en espiral" width="210"><br>Cuadrícula en espiral</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_cuad_franjas.webp" alt="Franjas verticales" width="210"><br>Franjas verticales</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/t_logo.webp" alt="Con tu logo o icono" width="210"><br>Con tu logo o icono</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/t_circulo.webp" alt="Círculo" width="210"><br>Círculo</td></tr>
</table>

### Montajes

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_ramp.webp" alt="Speed ramp de autos" width="210"><br>Speed ramp de autos</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_zoom.webp" alt="Speed ramp con zoom" width="210"><br>Speed ramp con zoom</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_viaje.webp" alt="Recap de viaje" width="210"><br>Recap de viaje</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_negocio.webp" alt="Tu negocio en movimiento" width="210"><br>Tu negocio en movimiento</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_latigo.webp" alt="Speed ramp con barridos" width="210"><br>Speed ramp con barridos</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_giro.webp" alt="Speed ramp con giros" width="210"><br>Speed ramp con giros</td></tr>
</table>

### Logos

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_dibuja.webp" alt="Se dibuja y destella" width="210"><br>Se dibuja y destella</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_rebota.webp" alt="Cae y bota" width="210"><br>Cae y bota</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_lado.webp" alt="Logo y nombre al lado" width="210"><br>Logo y nombre al lado</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_neon.webp" alt="Se enciende en neón" width="210"><br>Se enciende en neón</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_malla.webp" alt="Ficha de color" width="210"><br>Ficha de color</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_3d.webp" alt="Logo macizo 3D" width="210"><br>Logo macizo 3D</td></tr>
</table>

### Flyers

<table>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_concierto.webp" alt="Concierto de noche" width="210"><br>Concierto de noche</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_oferta.webp" alt="Oferta con número gigante" width="210"><br>Oferta con número gigante</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_comida.webp" alt="Plato del día" width="210"><br>Plato del día</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_casa.webp" alt="Casa en venta" width="210"><br>Casa en venta</td></tr>
<tr><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_editorial.webp" alt="Portada de revista" width="210"><br>Portada de revista</td><td align="center" width="25%"><img src="https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_gym.webp" alt="Gimnasio con fuerza" width="210"><br>Gimnasio con fuerza</td></tr>
</table>

<!-- fin colecciones -->

## English

AI connector (Claude, Cursor, VS Code, Codex, Gemini and any MCP client) for Motion Studio, a Windows app that builds editable motion graphics in CapCut desktop. Paste `Install Motion Studio from https://github.com/Willksoft/motion-studio` into Claude Code, or run the PowerShell line above. The free version includes 74 elements; [Pro](https://motionstudio.willksoft.dev/#precios) unlocks all 978. The app interface is in Spanish.

## Licencia

El contenido de este repositorio es [MIT](LICENSE). El programa Motion Studio, sus elementos y sus plantillas no lo son: se rigen por sus [términos](https://motionstudio.willksoft.dev/terminos). Los videos y las muestras tampoco: solo se pueden usar para hablar de Motion Studio.
