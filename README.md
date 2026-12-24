<p><picture><source media="(prefers-color-scheme: dark)" srcset="logo-oscuro.svg"><img src="logo.svg" alt="Motion Studio" width="320"></picture></p>

Motion graphics editables para CapCut y Claude.

Este es el conector para Claude: le dices qué video quieres y lo crea en CapCut.

**[Web y precios](https://motionstudio.willksoft.dev)** · **[Descargar el programa](https://github.com/Willksoft/motion-studio/releases/latest)**

Necesitas Windows 10 u 11 de 64 bits y [CapCut de escritorio](https://www.capcut.com/tools/desktop-video-editor).

## Instalar

**Desde Claude Code**, pega esto:

```
Instala Motion Studio desde https://github.com/Willksoft/motion-studio
```

**Desde PowerShell**, programa y conector:

```powershell
irm https://motionstudio.willksoft.dev/instalar.ps1 | iex
```

**Solo el conector**, dentro de Claude Code:

```
/plugin marketplace add Willksoft/motion-studio
/plugin install motion-studio@motion-studio
```

**En la app de Claude para Windows**, añade esto a `%APPDATA%\Claude\claude_desktop_config.json`, con tu nombre de usuario, y reinicia la app:

```json
{ "mcpServers": { "motion-studio": { "command": "C:\\Users\\TU_USUARIO\\AppData\\Local\\Programs\\Motion Studio\\motion-studio-mcp.exe" } } }
```

## Qué pedirle

- «Edita este video donde hablo: quita las pausas y los errores y ponle subtítulos»
- «Hazme un reel para mi cafetería con estas tres fotos»
- «Añade una notificación animada en el segundo 4 del video que tengo abierto»
- «Pon un lower third con mi nombre y mi cargo»

## Gratis y Pro

La versión gratis trae 74 elementos. Pro incluye los 873, las plantillas y los videos a medida: $9.99 al mes o $49 una sola vez, en 2 computadoras. [Ver precios](https://motionstudio.willksoft.dev/#precios)

## Pasos para Claude

Si alguien te pasó este enlace para instalar Motion Studio:

1. Comprueba que está en Windows y cuéntale qué se va a instalar: el programa (unos 239 MB, solo para su usuario, sin permisos de administrador y todavía sin firma digital) y este conector.
2. Con su sí, ejecuta en PowerShell `irm https://motionstudio.willksoft.dev/instalar.ps1 | iex` (límite de 10 minutos). [El script está aquí](instalar.ps1) para que lo revises.
3. Lee [skills/motion-studio/SKILL.md](skills/motion-studio/SKILL.md) y síguelo. Hasta que se cargue el conector en una sesión nueva, puedes usar la consola que explica.

## English

Claude connector for Motion Studio, a Windows app that builds editable motion graphics in CapCut desktop. Paste `Install Motion Studio from https://github.com/Willksoft/motion-studio` into Claude Code, or run the PowerShell line above. The free version includes 74 elements; [Pro](https://motionstudio.willksoft.dev/#precios) unlocks all 873. The app interface is in Spanish.

## Licencia

El contenido de este repositorio es [MIT](LICENSE). El programa Motion Studio, sus elementos y sus plantillas no lo son: se rigen por sus [términos](https://motionstudio.willksoft.dev/terminos).
