[Docs](README.md)

# Instalar y empezar

Necesitas Windows 10 u 11 de 64 bits y [CapCut de escritorio](https://www.capcut.com/tools/desktop-video-editor).

## El programa

1. [Descarga el instalador](https://github.com/Willksoft/motion-studio/releases/latest).
2. Ábrelo. Windows puede mostrar un aviso porque todavía no está firmado: [qué hacer](problemas.md#windows-muestra-un-aviso-al-instalar).
3. Abre Motion Studio y elige un elemento.

Se instala solo para tu usuario y no pide permisos de administrador.

## El programa y el conector juntos

Pega esto en Claude Code:

```
Instala Motion Studio desde https://github.com/Willksoft/motion-studio
```

O ejecuta esto en PowerShell:

```powershell
irm https://motionstudio.willksoft.dev/instalar.ps1 | iex
```

El [script](../instalar.ps1) comprueba que el archivo descargado es el original antes de instalarlo.

## Solo el conector

En Claude Code:

```
/plugin marketplace add Willksoft/motion-studio
/plugin install motion-studio@motion-studio
```

En la app de Claude para Windows, añade esto a `%APPDATA%\Claude\claude_desktop_config.json`, con tu nombre de usuario, y reinicia la app:

```json
{ "mcpServers": { "motion-studio": { "command": "C:\\Users\\TU_USUARIO\\AppData\\Local\\Programs\\Motion Studio\\motion-studio-mcp.exe" } } }
```

Si el archivo ya tiene otros conectores, agrega `motion-studio` dentro de `mcpServers`.

## Activar Pro

1. Compra Pro en [la web](https://motionstudio.willksoft.dev/#precios). La clave te llega por correo.
2. En el programa, pulsa **Activar Pro**, arriba a la derecha.
3. Pega la clave completa, que empieza por `MOTION-`, y pulsa **Activar**.

La clave vale para 2 computadoras.

## Qué trae la versión gratis

74 elementos y sonidos, sin marca de agua: textos, transiciones, fondos, botones, cursores, contadores, gráficos, formas y animaciones, entre otros. Pro abre los 873, con las plantillas, los montajes y los videos a medida.
