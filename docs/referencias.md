[Docs](README.md)

# Referencias para la IA

Para que Claude u otra IA vea cómo son los videos y los elementos, y los use al crear uno nuevo.

**Cómo usarla**

1. Descarga y mira la hoja de cuadros del video que se parezca a lo que te piden. Cada cuadro lleva su segundo.
2. Copia el ritmo, la composición y el tipo de movimiento. No copies los textos ni las marcas del ejemplo.
3. Busca el elemento por su `id` con `capcut_elements`, que da sus ajustes. Luego `capcut_element_preview` y, con el sí de la persona, `capcut_element_add`.
4. Los elementos marcados Pro necesitan licencia. Dilo antes de proponerlos.

Las miniaturas son un cuadro fijo; el enlace de cada nombre abre la animación. Aquí hay una selección: `capcut_elements` lista los 1.652.

## Videos

### Subtítulos de reel

8 s, vertical 9:16. [Video](https://motionstudio.willksoft.dev/v/subtitulos.mp4)

![Cuadros del video de subtítulos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/subtitulos.jpg)

Ocho estilos seguidos, uno por segundo aproximadamente. Todos mezclan tamaños, fuentes o colores: una parte pequeña lleva la frase y la palabra clave ocupa el protagonismo.

| Segundo | Estilo | Qué hace |
|---|---|---|
| 0 a 1 | `su_mezcla` | Texto pequeño blanco y palabra clave grande en color |
| 1 a 2 | `su_firma` | Palabra ancha en mayúsculas con una cursiva dorada encima |
| 2 a 3 | `su_impacto` | Dos palabras enormes, inclinadas, la segunda en rojo |
| 3 a 4 | `su_marcador` | Palabra clave sobre un rectángulo de color |
| 4 a 5 | `su_apilada` | Líneas condensadas que se apilan, con una en amarillo |
| 5 a 6 | `su_tiras` | Cada palabra en su tira de papel de color |
| 6 a 7 | `su_letras` | La palabra clave cae letra a letra |
| 7 a 8 | `su_cursiva` | Frase fina y palabra clave en cursiva grande |

Reglas: pocas palabras a la vez, una sola palabra clave por frase, y el texto fuera de la cara. En `capcut_edit_recording`, la palabra clave se marca entre `*asteriscos*`.

### Edición de una grabación

23 s, horizontal 16:9. [Video](https://motionstudio.willksoft.dev/v/edicion.mp4)

![Cuadros de la edición de una grabación](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/edicion.jpg)

- **0 a 7,5 s:** la grabación original de 33 s, acelerada. En rojo, lo que sobra: pausas, una frase repetida y una muletilla.
- **7,5 a 8,8 s:** los trozos buenos se juntan.
- **8,8 s al final:** el resultado, de 14 s. Acercamientos alternos en los cortes, subtítulos `su_firma` y un `contador` cuando dice «tres horas».

Se hace con `capcut_edit_recording`: `plan`, corregir, `preview` y `build`.

### Rampas de velocidad

10 s, vertical 9:16. [Video](https://motionstudio.willksoft.dev/v/autos.mp4)

![Cuadros del montaje de autos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/autos.jpg)

Seis tomas del mismo auto. Cada una entra rápido, frena para que se vea el detalle y vuelve a acelerar hacia el corte, con desenfoque de movimiento. Alterna planos generales y detalles, y termina con el frente casi quieto. Todas las tomas comparten luz y color. No lleva sonidos en las transiciones. Para algo parecido: `m_ramp`, cambiando solo las tomas.

### Montaje en cuadrícula

10 s, vertical 9:16. [Video](https://motionstudio.willksoft.dev/v/cuadricula.mp4)

![Cuadros del montaje en cuadrícula](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/cuadricula.jpg)

Siete tomas de temas distintos. En cada corte la pantalla se divide en 3 × 3 y la toma nueva entra por casillas que parpadean en blanco. El orden cambia en cada corte: en fila, en ajedrez, desde el centro. La toma queda limpia alrededor de un segundo antes del siguiente corte. Para algo parecido: transiciones `tr_cuad_*`.

### Showreel

92 s, horizontal 16:9, con música a 120 pulsos por minuto. [Video](https://motionstudio.willksoft.dev/v/showreel.mp4)

![Cuadros del showreel](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/showreel.jpg)

Ráfaga de elementos con los cortes al pulso de la música y un rótulo pequeño abajo a la izquierda que nombra cada colección.

- **0 a 4 s:** arranque sin rótulo, con lo más vistoso.
- **4 a 50 s:** colecciones, en este orden: textos, fondos, interfaces, islas y mapas, cristal, carruseles, transiciones, subtítulos y datos.
- **50 a 66 s:** el programa y CapCut en uso, con acercamientos a lo que se toca.
- **66 a 82 s:** se le pide a Claude una edición y un reel. Se ve la caja donde se escribe, la grabación con lo que se quita en rojo, el resultado con subtítulos y tres tomas verticales de una cafetería.
- **82 a 88 s:** un muro con todos los elementos que se aleja y se oscurece.
- **88 a 92 s:** frase de cierre y logo.

### Recorrido por el programa

54 s, horizontal 16:9. [Video](https://motionstudio.willksoft.dev/v/recorrido.mp4)

![Cuadros del recorrido](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/recorrido.jpg)

Entra en cada módulo y baja por sus elementos. Sirve para saber qué hay y dónde está en la ventana.

### Tutorial: tu primer texto

27 s, horizontal 16:9. [Video](https://motionstudio.willksoft.dev/v/tutorial1.mp4) · [Pasos escritos](tutoriales.md#tu-primer-texto-animado)

![Cuadros del primer tutorial](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/tutorial1.jpg)

### Tutorial: un carrusel

29 s, horizontal 16:9. [Video](https://motionstudio.willksoft.dev/v/tutorial2.mp4) · [Pasos escritos](tutoriales.md#un-carrusel-con-tus-fotos)

![Cuadros del segundo tutorial](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/tutorial2.jpg)

Los dos tutoriales siguen la misma forma: un paso numerado por escena, frase corta abajo y acercamiento a lo que se toca.

## Elementos

### Textos

![Miniaturas de Textos con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-textos.jpg)

- `minimal`: [Minimal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/minimal.webp), gratis
- `innova`: [Innovador](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/innova.webp), Pro
- `k_enfoca`: [Aparece desde el desenfoque](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/k_enfoca.webp), Pro
- `tx_circulo`: [En círculo](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tx_circulo.webp), Pro
- `tx_n142`: [Mezcla 142](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tx_n142.webp), Pro
- `oro`: [Oro puro](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/oro.webp), gratis
- `foto_texto`: [Foto dentro del texto](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/foto_texto.webp), Pro
- `movimiento`: [Movimiento](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/movimiento.webp), gratis

### Subtítulos

![Miniaturas de Subtítulos con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-subtitulos.jpg)

- `su_mezcla`: [Palabra pequeña y frase gigante](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_mezcla.webp), Pro
- `su_firma`: [Firma sobre la palabra](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_firma.webp), Pro
- `su_impacto`: [Golpe a pantalla completa](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_impacto.webp), Pro
- `su_marcador`: [Palabra marcada](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_marcador.webp), Pro
- `su_apilada`: [Bloque apilado](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_apilada.webp), Pro
- `su_tiras`: [Tiras de papel](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_tiras.webp), Pro
- `su_letras`: [Letras que rebotan](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_letras.webp), Pro
- `su_cursiva`: [Fina y cursiva](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/su_cursiva.webp), Pro

### Carruseles

![Miniaturas de Carruseles con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-carruseles.jpg)

- `carrusel3d`: [Carrusel 3D](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/carrusel3d.webp), Pro
- `ca_ruleta`: [Ruleta](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_ruleta.webp), Pro
- `ca_abanico`: [Mano de cartas](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_abanico.webp), Pro
- `ca_anillo`: [Anillo 3D](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_anillo.webp), Pro
- `ca_pila`: [Pila en profundidad](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ca_pila.webp), Pro
- `polaroid`: [Polaroid](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/polaroid.webp), gratis
- `pila`: [Pila que se reparte](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/pila.webp), gratis
- `desliza`: [Deslizar con el dedo](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/desliza.webp), Pro

### Interfaces

![Miniaturas de Interfaces con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-interfaces.jpg)

- `precio`: [Tarjeta de precio](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/precio.webp), gratis
- `neon3`: [Tarjetas de neón](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/neon3.webp), Pro
- `u_bento`: [Panel de tarjetas (bento)](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/u_bento.webp), Pro
- `rc_compara`: [Antes contra ahora](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/rc_compara.webp), Pro
- `bt_cristal`: [Cristal de color](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/bt_cristal.webp), Pro
- `g_carpeta`: [Carpeta de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_carpeta.webp), Pro
- `interruptor`: [Interruptor](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/interruptor.webp), gratis
- `antes`: [Antes y después](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/antes.webp), gratis

### Chats

![Miniaturas de Chats con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-chats.jpg)

- `ch_lq_whatsapp`: [Cristal líquido · WhatsApp](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_lq_whatsapp.webp), Pro
- `ch_s_liquido`: [Mensajes de cristal líquido](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_s_liquido.webp), Pro
- `ch_voz_c`: [Nota de voz de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_voz_c.webp), Pro
- `ch_encuesta_c`: [Encuesta en el chat de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_encuesta_c.webp), Pro
- `ch_reaccion_c`: [Reaccionar a un mensaje de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_reaccion_c.webp), Pro
- `ch_venta_c`: [Venta por chat de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_venta_c.webp), Pro
- `ch_vi_mensajes`: [Vidrio esmerilado · Mensajes](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_vi_mensajes.webp), Pro
- `ch_m_holo`: [Chat holográfico](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/ch_m_holo.webp), Pro

### Cristal

![Miniaturas de Cristal con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-cristal.jpg)

- `g_boton`: [Botón de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_boton.webp), Pro
- `g_interruptor`: [Interruptor de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_interruptor.webp), Pro
- `g_clima`: [Reloj y clima](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_clima.webp), Pro
- `g_volumen`: [Control deslizante](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/g_volumen.webp), Pro
- `bd_aviso`: [Aviso de cristal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/bd_aviso.webp), Pro
- `o_cristal`: [Orbe de asistente](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_cristal.webp), Pro
- `o_cara`: [Orbe con ojos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_cara.webp), Pro
- `o_voz`: [Orbe que escucha](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/o_voz.webp), Pro

### Datos

![Miniaturas de Datos con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-datos.jpg)

- `contador`: [Contador](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/contador.webp), gratis
- `dona`: [Anillo de porcentaje](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dona.webp), Pro
- `l_barras`: [Panel de luz con barras](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_barras.webp), Pro
- `l_rejilla`: [Días que se encienden](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_rejilla.webp), Pro
- `l_doble`: [Tarjeta doble de resultados](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_doble.webp), Pro
- `is_bolsa`: [Acción que sube](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/is_bolsa.webp), Pro
- `is_clima`: [Sol por horas](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/is_clima.webp), Pro
- `cl_rango`: [Elegir fechas](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/cl_rango.webp), Pro

### Mapas

![Miniaturas de Mapas con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-mapas.jpg)

- `mp_ruta`: [Ruta hasta tu casa](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_ruta.webp), Pro
- `mp_pin`: [Aquí estamos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_pin.webp), Pro
- `mp_3d`: [Ciudad en perspectiva](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_3d.webp), Pro
- `mp_mundo`: [Conexiones por el mundo](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_mundo.webp), Pro
- `mp_sedes`: [Dónde estamos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_sedes.webp), Pro
- `mp_globo`: [Globo que gira](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/mp_globo.webp), Pro

### Fondos

![Miniaturas de Fondos con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-fondos.jpg)

- `dg_11`: [11 Mango](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_11.webp), Pro
- `dg_21`: [21 Granada](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_21.webp), Pro
- `dg_41`: [41 Patriota](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_41.webp), Pro
- `dg_51`: [51 Turquesa](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/dg_51.webp), Pro
- `fu_colina`: [Colina de luz](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fu_colina.webp), Pro
- `fu_anillo`: [Arco encendido](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fu_anillo.webp), Pro
- `f_flechas`: [Pliegues en flecha](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/f_flechas.webp), Pro
- `aurora`: [Aurora](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/aurora.webp), gratis

### Transiciones

![Miniaturas de Transiciones con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-transiciones.jpg)

- `tr_fuga`: [Fuga de luz](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_fuga.webp), Pro
- `tr_panal`: [Panal](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_panal.webp), Pro
- `tr_cuad_espiral`: [Cuadrícula en espiral](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_cuad_espiral.webp), Pro
- `tr_cuad_franjas`: [Franjas verticales](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/tr_cuad_franjas.webp), Pro
- `t_logo`: [Con tu logo o icono](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/t_logo.webp), Pro
- `t_circulo`: [Círculo](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/t_circulo.webp), gratis

### Montajes

![Miniaturas de Montajes con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-montajes.jpg)

- `m_ramp`: [Speed ramp de autos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_ramp.webp), Pro
- `m_zoom`: [Speed ramp con zoom](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_zoom.webp), Pro
- `m_viaje`: [Recap de viaje](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_viaje.webp), Pro
- `m_negocio`: [Tu negocio en movimiento](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_negocio.webp), Pro
- `m_latigo`: [Speed ramp con barridos](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_latigo.webp), Pro
- `m_giro`: [Speed ramp con giros](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/m_giro.webp), Pro

### Logos

![Miniaturas de Logos con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-logos.jpg)

- `l_dibuja`: [Se dibuja y destella](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_dibuja.webp), Pro
- `l_rebota`: [Cae y bota](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_rebota.webp), gratis
- `l_lado`: [Logo y nombre al lado](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_lado.webp), gratis
- `l_neon`: [Se enciende en neón](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_neon.webp), Pro
- `l_malla`: [Ficha de color](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_malla.webp), Pro
- `l_3d`: [Logo macizo 3D](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/l_3d.webp), Pro

### Flyers

![Miniaturas de Flyers con su id](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/hojas/elementos-flyers.jpg)

- `fl_concierto`: [Concierto de noche](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_concierto.webp), Pro
- `fl_oferta`: [Oferta con número gigante](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_oferta.webp), Pro
- `fl_comida`: [Plato del día](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_comida.webp), Pro
- `fl_casa`: [Casa en venta](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_casa.webp), Pro
- `fl_editorial`: [Portada de revista](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_editorial.webp), Pro
- `fl_gym`: [Gimnasio con fuerza](https://raw.githubusercontent.com/Willksoft/motion-studio/muestras/elementos/fl_gym.webp), Pro
