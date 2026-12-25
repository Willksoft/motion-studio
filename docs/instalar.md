[Docs](README.md)

# Instalar y empezar

Necesitas Windows 10 u 11 de 64 bits y [CapCut de escritorio](https://www.capcut.com/tools/desktop-video-editor).

## El programa

1. [Descarga el instalador](https://github.com/Willksoft/motion-studio/releases/latest).
2. Ábrelo. Windows puede mostrar un aviso porque todavía no está firmado: [qué hacer](problemas.md#windows-muestra-un-aviso-al-instalar).
3. Abre Motion Studio y elige un elemento.

Se instala solo para tu usuario y no pide permisos de administrador.

## Con una línea

Pégala en PowerShell, en CMD o en la terminal de tu editor:

```powershell
powershell -c "irm https://motionstudio.willksoft.dev/instalar.ps1 | iex"
```

Descarga el instalador, comprueba que es el original, lo instala y lo conecta a los programas con IA que tengas. El [script](../instalar.ps1) está a la vista. Para instalar sin conectar ninguno, escribe antes `$env:MOTION_SIN_IA = 1`.

## Que lo haga tu IA

Pega esto en Claude Code, Cursor, Codex o el que uses:

```
Instala Motion Studio desde https://github.com/Willksoft/motion-studio
```

## Solo el conector

Con el programa ya instalado, abre **Ajustes**, **Programa**, y en **Pedírselo a tu IA** pulsa **Conectar** junto al que uses: Claude, Claude Code, Cursor, VS Code, Windsurf, Codex, Gemini CLI, Antigravity, Cline, Kiro, OpenCode, Copilot CLI o LM Studio. Después ciérralo y ábrelo.

A los que leen skills les instala también la [guía de Motion Studio](../skills/motion-studio/SKILL.md).

Desde la terminal es lo mismo:

```powershell
& "$env:LOCALAPPDATA\Programs\Motion Studio\motion-studio-mcp.exe" conectar
```

`conectar cursor` conecta solo ese y `desconectar cursor` lo quita. Antes de tocar un archivo, guarda una copia al lado.

Para otro programa que acepte conectores MCP, usa esta configuración con tu nombre de usuario:

```json
{ "mcpServers": { "motion-studio": { "command": "C:\\Users\\TU_USUARIO\\AppData\\Local\\Programs\\Motion Studio\\motion-studio-mcp.exe" } } }
```

## Activar Pro

1. En el programa, pulsa **Activar Pro**, arriba a la derecha, y luego **Comprar Pro**. Pagas en el navegador.
2. Al terminar, pulsa **Activar Motion Studio** en la página de gracias. El programa se activa solo.

En otra computadora, o si ya compraste: pulsa **Activar Pro**, escribe el correo de tu compra y pon el código de 6 números que te llega.

Pro vale para 2 computadoras.

## Qué trae la versión gratis

305 elementos y sonidos, sin marca de agua: textos, transiciones, fondos, botones, cursores, contadores, gráficos, formas y animaciones, entre otros. Pro abre los 1.652, con las plantillas, los montajes y los videos a medida.
