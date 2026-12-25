# Motion Studio: instalador de una linea para Windows (sirve en PowerShell, CMD y la terminal de cualquier editor)
#   powershell -c "irm https://motionstudio.willksoft.dev/instalar.ps1 | iex"
# Comprueba si ya esta, descarga el instalador, verifica su huella SHA-256, lo instala solo para tu usuario
# y lo conecta a los programas con IA que tengas (Claude, Cursor, VS Code, Codex, Gemini...). No pide permisos de administrador.
# Para instalar sin conectarlo a ninguno:  $env:MOTION_SIN_IA = 1
& {
  $ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
  $es = (Get-UICulture).TwoLetterISOLanguageName -eq 'es'
  function Di($a, $b, $c = 'Gray') { if ($es) { Write-Host $a -ForegroundColor $c } else { Write-Host $b -ForegroundColor $c } }
  try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch {}
  if (-not [Environment]::Is64BitOperatingSystem) { Di 'Motion Studio necesita Windows 10 u 11 de 64 bits.' 'Motion Studio needs 64-bit Windows 10 or 11.' Red; return }
  $web = 'https://motionstudio.willksoft.dev'; if ($env:MOTION_WEB) { $web = $env:MOTION_WEB }
  $dir = Join-Path $env:LOCALAPPDATA 'Programs\Motion Studio'; $exe = Join-Path $dir 'Motion Studio.exe'; $mcp = Join-Path $dir 'motion-studio-mcp.exe'
  try { $v = Invoke-RestMethod "$web/version.json" -UseBasicParsing } catch { Di 'No hay conexion con motionstudio.willksoft.dev. Revisa tu internet e intentalo de nuevo.' 'Could not reach motionstudio.willksoft.dev. Check your connection and try again.' Red; return }
  $tiene = $null; if ((Test-Path $exe) -and (Test-Path $mcp)) { $tiene = "$((Get-Item $exe).VersionInfo.ProductVersion)".Trim() }
  if ($tiene -and ([version]$tiene -ge [version]$v.version)) { Di "Motion Studio $tiene ya esta instalado." "Motion Studio $tiene is already installed." }
  else {
    $f = Join-Path ([IO.Path]::GetTempPath()) "Motion-Studio-$($v.version).exe"
    Di "Descargando Motion Studio $($v.version) ($($v.mb) MB). Puede tardar unos minutos..." "Downloading Motion Studio $($v.version) ($($v.mb) MB). This can take a few minutes..."
    try {
      (New-Object Net.WebClient).DownloadFile($v.url, $f)
      if ((Get-FileHash $f -Algorithm SHA256).Hash -ne $v.sha256) { Di 'El archivo descargado no coincide con el original, asi que no se instalo. Intentalo de nuevo.' 'The downloaded file does not match the original, so nothing was installed. Try again.' Red; return }
      Di 'Archivo verificado. Instalando...' 'File verified. Installing...'
      $p = Start-Process $f -ArgumentList '/SILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -Wait -PassThru
      if ($p.ExitCode -ne 0) { Di "La instalacion no termino (codigo $($p.ExitCode))." "The installation did not finish (code $($p.ExitCode))." Red; return }
      Di 'Motion Studio quedo instalado. Lo tienes en el menu Inicio.' 'Motion Studio is installed. Find it in the Start menu.' Green
    } catch { Di "No se pudo descargar: $($_.Exception.Message)" "Download failed: $($_.Exception.Message)" Red; return
    } finally { Remove-Item $f -ErrorAction SilentlyContinue }
  }
  if (-not (Test-Path (Join-Path $env:LOCALAPPDATA 'CapCut\Apps'))) { Di 'Falta CapCut de escritorio: descargalo en https://www.capcut.com/tools/desktop-video-editor' 'You still need CapCut for desktop: https://www.capcut.com/tools/desktop-video-editor' Yellow }
  if (-not $env:MOTION_SIN_IA) {
    $ErrorActionPreference = 'Continue'; $r = $null
    try { $r = & $mcp conectar 2>$null | ConvertFrom-Json } catch {}
    if ($r.conectados) { Di "Conectado a: $($r.conectados -join ', '). Cierralos, abrelos y pideles un video." "Connected to: $($r.conectados -join ', '). Restart them and ask for a video." Green }
    if ($r.no_pude) { Di "No pude conectarlo a: $($r.no_pude -join ', '). Mira $web/ayuda#claude" "Could not connect to: $($r.no_pude -join ', '). See $web/en/help#claude" Yellow }
  }
}
