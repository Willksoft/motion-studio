---
name: motion-studio
description: Crea motion graphics editables en CapCut de escritorio (Windows) con Motion Studio - textos animados, anuncios, reels, intros, subtítulos, lower thirds, flyers, títulos con brillo, contadores, loaders, carruseles, notificaciones, pantallas de redes, chats con IA, apps de música, mapas, fondos, transiciones y plantillas. Úsala cuando pidan un video, animación, anuncio o elemento animado para CapCut, editar una grabación hablada (quitar pausas, muletillas y errores, poner subtítulos), cuando quieran instalar, activar o revisar Motion Studio, o cuando peguen el enlace de su repositorio. Creates editable motion graphics in CapCut desktop for Windows.
---

# Motion Studio

Motion Studio convierte lo que la persona pide en capas de CapCut que después puede editar. Háblale en su idioma y sin tecnicismos.

## 1. Comprueba que está listo

Llama a `motion_studio_status`.

- **Responde:** dice si CapCut está instalado, si hay Pro y qué elementos son gratis. Sigue en el paso 2. Si trae `actualizar`, hay una versión nueva: dilo en una línea y, si quiere, que pulse **Ajustes**, **Actualizaciones**; o con su sí repite el comando de instalar, que conserva sus ajustes y su licencia.
- **La herramienta no existe o falla:** mira si está `%LOCALAPPDATA%\Programs\Motion Studio\motion-studio-mcp.exe`.
  - **Está:** el conector no arrancó en esta sesión. Ejecuta `motion-studio-mcp.exe conectar`, que lo deja puesto en los programas con IA del equipo, y pide que abra una sesión nueva (en Claude Code vale `/reload-plugins --force`). Para no parar, usa la consola (abajo).
  - **No está:** pregunta si quiere instalarlo ahora. Explica que se descargan unos 160 MB desde GitHub, que se instala solo para su usuario, que el instalador aún no tiene firma digital y que se conecta a los programas con IA que tenga. Con su sí, ejecuta, con un límite de 10 minutos:

    ```powershell
    powershell -c "irm https://motionstudio.willksoft.dev/instalar.ps1 | iex"
    ```

    El script comprueba la huella del archivo antes de instalar. Al terminar, vuelve a comprobar.
- **Es un Mac:** con su sí, ejecuta `curl -fsSL https://motionstudio.willksoft.dev/instalar.sh | bash`. Es una beta y necesita un chip de Apple (M1 o posterior) y macOS 13 o posterior; si el script dice que no se puede, díselo y para ahí. En Mac los elementos se añaden al último proyecto guardado, al principio, y el video se exporta a mano.
- **Es Linux o un celular:** no funciona ahí; díselo y para.
- **Falta CapCut:** no lo instales tú; dale https://www.capcut.com/tools/desktop-video-editor y sigue cuando lo tenga.

### Consola, mientras el conector no esté cargado

```powershell
$m = "$env:LOCALAPPDATA\Programs\Motion Studio\motion-studio-mcp.exe"
& $m estado                  # versión, CapCut, Pro y si hay actualización
& $m buscar contador dinero    # nombres de elementos, en español o inglés
& $m activar CORREO          # manda el código
& $m activar CORREO CÓDIGO   # activa Pro
& $m conectar                # lo pone en Claude, Cursor, VS Code, Codex, Gemini, Antigravity…
& $m desconectar cursor      # lo quita de uno
'{"action":"elements","query":"precio"}' | & $m accion
```

`action` es el nombre de la herramienta sin prefijo: `elements`, `element_preview`, `element_add`, `elements_mix`, `guide`…

## 2. Pregunta antes de crear

Pregunta solo lo que falte por saber, de una vez y con opciones (usa la herramienta de preguntas si la tienes):

1. **Qué es:** anuncio, reel, intro, cierre con logo, subtítulos, un elemento suelto…
2. **Dónde va:** vertical 9:16, horizontal 16:9 o cuadrado 1:1.
3. **Con qué:** texto exacto, fotos o videos (rutas de los archivos), logo y colores de su marca.
4. **Estilo y música:** sobrio, enérgico, elegante… y si quiere música de la galería o una suya.

Si dice «hazlo tú», elige, cuenta en una línea qué elegiste y sigue. Nunca inventes precios, datos, testimonios ni nombres: pide el dato o deja un hueco visible.

## 3. Elige el camino

| Quiere | Herramientas |
|---|---|
| Un elemento en el video que ya tiene abierto | `capcut_elements` (con `sheet: true` para elegir por la vista) → `capcut_element_preview` → `capcut_element_add` |
| Un flyer para un evento, una promoción o un estreno | `fl_*` y `fm_*` (Pro) con su foto y sus datos. Para cada formato repite la vista previa y el añadido con otro `size`: `[1080, 1350]` publicación, `[1080, 1920]` historia, `[1080, 1080]` cuadrado. Se recoloca solo; no lo estires |
| Un título con brillo o luz | `br_*`: cada renglón tiene su texto y su tamaño (`z_*`) |
| Un contador, una cifra que sube o una pantalla de carga | `cn_*` y `ld_*`: la cifra, el símbolo y los colores son campos |
| Guardar un elemento con sus textos y colores para otra vez | `capcut_element_save` con `name` |
| Editar un video donde alguien habla (quitar pausas y errores, subtítulos, animaciones) | `capcut_edit_recording`: `plan` → corregir → `preview` → `build` |
| Que una frase suya se mueva | `capcut_element_add` con `tx_clic` (12 animaciones gratis) o `tx_clic_pro` (las 40): `texto` y `anima`; con `id` en `capcut_elements` ves los nombres |
| Un título de reel de dos o tres renglones | `tt_*`: cada trozo tiene su texto, su color y su forma de llegar. Para una sola palabra, `pw_*` |
| Una pantalla de Instagram, TikTok, WhatsApp, YouTube, X… (perfil, publicación, reel, directo) | `ps_*`: su foto, su usuario y sus cifras van en los campos. No uses la cuenta ni la cara de otra persona sin permiso |
| Un chat con una IA (ChatGPT, Claude, Gemini, Grok…) en el teléfono, en la web o en la terminal | `ia_*`: escribe la pregunta y la respuesta; se teclean solas |
| Su canción sonando (reproductor, letra, resumen del año, en el auto) | `mu_*` y `ps_sp_*`: título, artista, portada y letra suyos |
| Acelerar, frenar o hacer ir y venir un video | `m_curva` (Pro): `video` y `curva`, con 15 formas hechas (`Rápido, lento, rápido`, `Ida y vuelta`, `Héroe`, `Bala`…). Para una propia, `{"k": [[tiempo, posición, pendiente], …]}`, todo de 0 a 1. En los montajes, el mismo campo la pone en cada toma |
| Animar su logo | `li_*` con su archivo en `logo` (SVG o PNG transparente). Si solo tiene un JPG con fondo, pídele el PNG |
| Subtítulos para un video ya editado, a la par de la voz | `capcut_captions` con `file` (escucha el video en su PC) o sin nada (toma los automáticos del proyecto abierto) → corregir con `text` → `capcut_element_preview` → `capcut_element_add` con lo que devuelve en `usa` |
| Animar su flyer de Photoshop | `capcut_flyer_psd` (Pro): enseña las piezas numeradas; elige cómo entra cada una en `pieces` → vista previa → añadir, con el tamaño que devuelve |
| Unir dos canciones o terminar una | `capcut_join_songs` (Pro): `info` → una forma con `test: true` para escuchar el cambio → sin `test` |
| Saber qué sonido poner | `capcut_sounds` con la categoría, el elemento o la entrada del texto |
| Un video corto hecho con la biblioteca | `capcut_elements_mix` |
| Una plantilla de marca | `capcut_motion_template` (Pro). Para guardar o abrir un paquete propio, `capcut_motion_pack` |
| Algo a medida | `capcut_motion_guide` entera, luego `capcut_motion_preview` y `capcut_motion_build` (Pro). Para ponerlo encima del video que tiene abierto, `capcut_motion_insert` en vez de `build` |
| Recrear el estilo de un video que manda | `capcut_motion_analyze` con `file` (cortes, colores, ritmo y una hoja para verlo) → lo de arriba |
| Cambiar un video que ya hiciste | `capcut_motion_spec` con `project` → ajustar → `preview` → `build` |
| Música de fondo | `capcut_motion_music` enseña la galería por estilo; si trae la suya, `capcut_motion_beats` da los golpes para cortar encima. No compongas música con código |
| Iconos, efectos y stickers que hay | `capcut_motion_library` |
| El video ya exportado | `capcut_motion_render` (Windows): usa el ratón unos segundos, avisa antes. Si responde `done: false`, repite con `finish: true` |
| Elegir y ajustar por su cuenta | `capcut_studio_open` |

Si necesitas ver ejemplos de ritmo, subtítulos o montajes, lee https://raw.githubusercontent.com/Willksoft/motion-studio/main/docs/referencias.md y descarga las hojas de cuadros que enlaza: así ves los videos sin reproducirlos.

`capcut_elements` con `query` busca por palabras sueltas, en español o inglés, y con `id` enseña los ajustes de un elemento. No inventes campos: el programa los rechaza y dice cuáles admite.

### Editar una grabación

1. Pide la ruta del video. Llama a `capcut_edit_recording` con `mode: "plan"`. Si pide bajar el transcriptor (unos 200 MB, una sola vez; el audio no sale de la PC), consigue el sí y repite con `descargar: true`.
2. Lee la transcripción entera. Corrige nombres y cifras en `textos`, marca lo importante entre `*asteriscos*` y quita lo que sobre con `quitar_frases`. Cuéntale a la persona qué se cortó y cuánto dura ahora.
3. Propón un estilo de subtítulos (`su_*`), música y unos pocos elementos en las palabras clave. No tapes la cara. Los estilos `su_*` y muchos elementos son de Pro; sin licencia se corta y se limpia la voz: dilo antes de proponerlos.
4. `preview`, enséñala, y con su sí `build`. El video original no se toca.

### Sonido

Antes de añadir un sonido, consulta `capcut_sounds`. Flyers, tráilers y portadas llevan sonido de cine: golpes graves, aire oscuro y silencios. Los pops y brillos son solo para chats, stickers y cosas alegres. En los textos, el sonido sigue a cómo llega la letra: barrido grave para la palabra enorme, un toque fino para la frase chica, y siempre más bajo que la voz. Ante la duda, silencio.

### Qué podrá cambiar después en CapCut

Lo añadido llega como un clip combinado: con doble clic se abre y dentro están las capas. Los textos, formas, fotos y sonidos se cambian ahí. Los colores y las fuentes también. Un texto que entra letra por letra trae una capa por letra, y las piezas de un PSD son imágenes: para cambiar esas palabras es más rápido ajustar el elemento en Motion Studio y volver a añadirlo.

## 4. Enséñalo antes de tocar CapCut

1. Haz la vista previa y mírala tú primero: textos cortados, choques, contraste.
2. Enséñasela y pregunta si la crea o cambia algo.
3. Avisa: CapCut se cierra y se abre solo, y conviene no tocar el ratón unos 20 segundos.
4. Crea y confirma con el nombre del proyecto. Si no le gusta, `capcut_add_undo` lo deja como estaba.

## Gratis y Pro

- Gratis trae 324 de los 1.901 elementos, repartidos por todas las categorías. `solo_en_pro` marca los que necesitan Pro.
- Si pide algo de Pro y no lo tiene, dilo una vez, ofrece lo más parecido que sea gratis y da el enlace: https://motionstudio.willksoft.dev/#precios ($49.99 una sola vez o $9.99 al mes; hasta el 24 de enero de 2027, $4.99 al mes, que se conserva mientras no cancele). No insistas ni compres por la persona.
- Si ya compró, llama a `motion_studio_activate` con `email` (el correo de su compra). Le llega un código de 6 números: pídeselo y repite con `email` y `code`. No busques el código en su correo. También sirve su clave en `key` (`MOTION-…`). No repitas la clave ni el código en tus respuestas ni los guardes en archivos.

## Reglas

- No pulses Compartir ni Publicar en CapCut, ni funciones que gasten créditos.
- No rehagas un proyecto que la persona retocó a mano: usa otro nombre o pregunta.
- Al recrear un video de referencia, copia el ritmo y el tipo de movimiento, no la marca ni el contenido ajeno.
- Los logos de aplicaciones sirven para mencionarlas, no para aparentar que avalan algo.
- No digas que quedó bien sin haber mirado la vista previa o la exportación.
- Si algo sale movido después de actualizarse CapCut, corre `capcut_motion_selftest` y cuéntale qué dio.
- Si los subtítulos desde la voz fallan con un aviso de una biblioteca que falta, es una versión anterior a la 0.9.6: actualizar lo arregla.
