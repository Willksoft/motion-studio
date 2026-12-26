#!/bin/bash
# Motion Studio: instalador de una linea para Mac
#   curl -fsSL https://motionstudio.willksoft.dev/instalar.sh | bash
# Descarga el programa, verifica su huella SHA-256, lo pone en Aplicaciones y lo conecta a los programas con IA que tengas.
# Para instalar sin conectarlo a ninguno:  MOTION_SIN_IA=1
instala() {
  set -euo pipefail
  local web="${MOTION_WEB:-https://motionstudio.willksoft.dev}" es=0 v url sha dir tmp vol app
  case "$(defaults read -g AppleLanguages 2>/dev/null | grep -m1 -oE '[a-z]{2}' || echo "${LANG:-}")" in es*) es=1 ;; esac
  di() { if [ "$es" = 1 ]; then echo "$1"; else echo "$2"; fi; }
  if [ "$(uname -s)" != Darwin ]; then di "Este comando es para Mac. En Windows: powershell -c \"irm $web/instalar.ps1 | iex\"" "This command is for Mac. On Windows: powershell -c \"irm $web/instalar.ps1 | iex\""; return 1; fi
  if [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" != 1 ]; then di 'Motion Studio para Mac necesita un chip de Apple (M1 o posterior).' 'Motion Studio for Mac needs an Apple chip (M1 or later).'; return 1; fi
  if [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 13 ]; then di 'Motion Studio necesita macOS 13 o posterior. Actualiza tu Mac e inténtalo de nuevo.' 'Motion Studio needs macOS 13 or later. Update your Mac and try again.'; return 1; fi
  v="$(curl -fsSL "$web/version.json")" || { di 'No hay conexión. Revisa tu internet e inténtalo de nuevo.' 'No connection. Check your internet and try again.'; return 1; }
  dato() { printf '%s' "$v" | plutil -extract "$1" raw -o - - 2>/dev/null || true; }
  url="$(dato archivo_mac)"; sha="$(dato sha256_mac)"
  if [ -z "$url" ] || [ -z "$sha" ]; then di "La versión para Mac todavía no está lista. Avísanos si la quieres: contacto@willksoft.dev" "The Mac version is not ready yet. Tell us if you want it: contacto@willksoft.dev"; return 1; fi
  tmp="$(mktemp -d)"; vol="$tmp/disco"; trap "hdiutil detach '$vol' -quiet 2>/dev/null || true; rm -rf '$tmp'" EXIT      # con las rutas ya escritas: al salir, las variables de la función no existen
  di "Descargando Motion Studio $(dato version). Puede tardar unos minutos…" "Downloading Motion Studio $(dato version). This can take a few minutes…"
  curl -fL --progress-bar "$url" -o "$tmp/ms.dmg"
  if [ "$(shasum -a 256 "$tmp/ms.dmg" | cut -d' ' -f1)" != "$sha" ]; then di 'El archivo descargado no coincide con el original, así que no se instaló.' 'The downloaded file does not match the original, so nothing was installed.'; return 1; fi
  dir=/Applications; [ -w "$dir" ] || { dir="$HOME/Applications"; mkdir -p "$dir"; }
  mkdir "$vol"; hdiutil attach "$tmp/ms.dmg" -nobrowse -readonly -mountpoint "$vol" -quiet
  app="$dir/Motion Studio.app"; ditto "$vol/Motion Studio.app" "$app.nuevo"; rm -rf "$app"; mv "$app.nuevo" "$app"
  # que el Mac lo conozca ya: así lo encuentra Spotlight y se activa solo al comprar
  /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$app" 2>/dev/null || true
  di "Motion Studio quedó instalado en $dir." "Motion Studio is installed in $dir."
  if [ -z "${MOTION_SIN_IA:-}" ]; then "$app/Contents/MacOS/motion-studio-mcp" conectar >/dev/null 2>&1 && di 'Conectado a tus programas con IA. Ciérralos y ábrelos.' 'Connected to your AI apps. Restart them.' || true; fi
}
instala
