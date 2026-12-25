---
name: motion-studio
description: Crea motion graphics editables en CapCut de escritorio (Windows) con Motion Studio - textos animados, anuncios, reels, intros, subtítulos, lower thirds, carruseles, notificaciones, mapas, fondos, transiciones y plantillas. Úsala cuando pidan un video, animación, anuncio o elemento animado para CapCut, editar una grabación hablada (quitar pausas, muletillas y errores, poner subtítulos), cuando quieran instalar, activar o revisar Motion Studio, o cuando peguen el enlace de su repositorio. Creates editable motion graphics in CapCut desktop for Windows.
---

# Motion Studio

Motion Studio convierte lo que la persona pide en capas de CapCut que después puede editar. Háblale en su idioma y sin tecnicismos.

## 1. Comprueba que está listo

Llama a `motion_studio_status`.

- **Responde:** dice si CapCut está instalado, si hay Pro y qué elementos son gratis. Sigue en el paso 2.
- **La herramienta no existe o falla:** mira si está `%LOCALAPPDATA%\Programs\Motion Studio\motion-studio-mcp.exe`.
  - **Está:** el conector no arrancó en esta sesión. Pide que escriba `/reload-plugins --force` o que abra una sesión nueva. Para no parar, usa la consola (abajo).
  - **No está:** pregunta si quiere instalarlo ahora. Explica que se descargan unos 239 MB desde GitHub, que se instala solo para su usuario y que el instalador aún no tiene firma digital. Con su sí, ejecuta en PowerShell, con un límite de 10 minutos:

    ```powershell
    irm https://motionstudio.willksoft.dev/instalar.ps1 | iex
    ```

    El script comprueba la huella del archivo antes de instalar. Al terminar, vuelve a comprobar.
- **No es Windows:** dile que Motion Studio solo funciona en Windows y para ahí.
- **Falta CapCut:** no lo instales tú; dale https://www.capcut.com/tools/desktop-video-editor y sigue cuando lo tenga.

### Consola, mientras el conector no esté cargado

```powershell
$m = "$env:LOCALAPPDATA\Programs\Motion Studio\motion-studio-mcp.exe"
& $m estado
& $m activar CORREO          # manda el código
& $m activar CORREO CÓDIGO   # activa Pro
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
| Editar un video donde alguien habla (quitar pausas y errores, subtítulos, animaciones) | `capcut_edit_recording`: `plan` → corregir → `preview` → `build` |
| Un video corto hecho con la biblioteca | `capcut_elements_mix` |
| Una plantilla de marca | `capcut_motion_template` (Pro) |
| Algo a medida o recrear un estilo | `capcut_motion_guide` entera, luego `capcut_motion_preview` y `capcut_motion_build` (Pro) |
| Elegir y ajustar por su cuenta | `capcut_studio_open` |

Si necesitas ver ejemplos de ritmo, subtítulos o montajes, lee https://raw.githubusercontent.com/Willksoft/motion-studio/main/docs/referencias.md y descarga las hojas de cuadros que enlaza: así ves los videos sin reproducirlos.

`capcut_elements` con `id` enseña los ajustes de un elemento. No inventes campos: el programa los rechaza y dice cuáles admite.

### Editar una grabación

1. Pide la ruta del video. Llama a `capcut_edit_recording` con `mode: "plan"`. Si pide bajar el transcriptor (unos 200 MB, una sola vez; el audio no sale de la PC), consigue el sí y repite con `descargar: true`.
2. Lee la transcripción entera. Corrige nombres y cifras en `textos`, marca lo importante entre `*asteriscos*` y quita lo que sobre con `quitar_frases`. Cuéntale a la persona qué se cortó y cuánto dura ahora.
3. Propón un estilo de subtítulos (`su_*`), música y unos pocos elementos en las palabras clave. No tapes la cara. Los estilos `su_*` y muchos elementos son de Pro; sin licencia se corta y se limpia la voz: dilo antes de proponerlos.
4. `preview`, enséñala, y con su sí `build`. El video original no se toca.

## 4. Enséñalo antes de tocar CapCut

1. Haz la vista previa y mírala tú primero: textos cortados, choques, contraste.
2. Enséñasela y pregunta si la crea o cambia algo.
3. Avisa: CapCut se cierra y se abre solo, y conviene no tocar el ratón unos 20 segundos.
4. Crea y confirma con el nombre del proyecto. Si no le gusta, `capcut_add_undo` lo deja como estaba.

## Gratis y Pro

- Gratis trae 74 elementos. `solo_en_pro` marca los que necesitan Pro.
- Si pide algo de Pro y no lo tiene, dilo una vez, ofrece lo más parecido que sea gratis y da el enlace: https://motionstudio.willksoft.dev/#precios ($49 una sola vez o $9.99 al mes; hasta el 24 de enero de 2027, $4.99 al mes, que se conserva mientras no cancele). No insistas ni compres por la persona.
- Si ya compró, llama a `motion_studio_activate` con `email` (el correo de su compra). Le llega un código de 6 números: pídeselo y repite con `email` y `code`. No busques el código en su correo. También sirve su clave en `key` (`MOTION-…`). No repitas la clave ni el código en tus respuestas ni los guardes en archivos.

## Reglas

- No pulses Compartir ni Publicar en CapCut, ni funciones que gasten créditos.
- No rehagas un proyecto que la persona retocó a mano: usa otro nombre o pregunta.
- Al recrear un video de referencia, copia el ritmo y el tipo de movimiento, no la marca ni el contenido ajeno.
- Los logos de aplicaciones sirven para mencionarlas, no para aparentar que avalan algo.
- No digas que quedó bien sin haber mirado la vista previa o la exportación.
