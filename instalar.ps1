# Motion Studio: instalador para PowerShell
#   irm https://motionstudio.willksoft.dev/instalar.ps1 | iex
# Comprueba si ya esta, descarga el instalador, verifica su huella SHA-256, lo instala solo para tu usuario
# y, si tienes Claude Code, le agrega el conector. No pide permisos de administrador.
& {
  $ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
  try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch {}
  if (-not [Environment]::Is64BitOperatingSystem) { Write-Host 'Motion Studio necesita Windows 10 u 11 de 64 bits.' -ForegroundColor Red; return }
  $dir = Join-Path $env:LOCALAPPDATA 'Programs\Motion Studio'; $exe = Join-Path $dir 'Motion Studio.exe'; $mcp = Join-Path $dir 'motion-studio-mcp.exe'
  try { $v = Invoke-RestMethod 'https://motionstudio.willksoft.dev/version.json' -UseBasicParsing } catch { Write-Host 'No hay conexion con motionstudio.willksoft.dev. Revisa tu internet e intentalo de nuevo.' -ForegroundColor Red; return }
  $tiene = $null; if ((Test-Path $exe) -and (Test-Path $mcp)) { $tiene = (Get-Item $exe).VersionInfo.ProductVersion.Trim() }
  if ($tiene -and ([version]$tiene -ge [version]$v.version)) { Write-Host "Motion Studio $tiene ya esta instalado." }
  else {
    $f = Join-Path ([IO.Path]::GetTempPath()) "Motion-Studio-$($v.version).exe"
    Write-Host "Descargando Motion Studio $($v.version) ($($v.mb) MB)..."
    try {
      (New-Object Net.WebClient).DownloadFile($v.url, $f)
      if ((Get-FileHash $f -Algorithm SHA256).Hash -ne $v.sha256) { Write-Host 'El archivo descargado no coincide con el original, asi que no se instalo. Intentalo de nuevo.' -ForegroundColor Red; return }
      Write-Host 'Archivo verificado. Instalando...'
      $p = Start-Process $f -ArgumentList '/SILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -Wait -PassThru
      if ($p.ExitCode -ne 0) { Write-Host "La instalacion no termino (codigo $($p.ExitCode))." -ForegroundColor Red; return }
      Write-Host 'Motion Studio quedo instalado.' -ForegroundColor Green
    } finally { Remove-Item $f -ErrorAction SilentlyContinue }
  }
  if (-not (Test-Path (Join-Path $env:LOCALAPPDATA 'CapCut\Apps'))) { Write-Host 'Falta CapCut de escritorio: descargalo en https://www.capcut.com/tools/desktop-video-editor' -ForegroundColor Yellow }
  if (Get-Command claude -ErrorAction SilentlyContinue) {
    $ErrorActionPreference = 'Continue'
    claude plugin marketplace add Willksoft/motion-studio | Out-Null
    claude plugin install motion-studio@motion-studio --scope user | Out-Null
    if ($LASTEXITCODE -eq 0) { Write-Host 'Conector agregado a Claude Code. Abre una sesion nueva y pidele un video.' -ForegroundColor Green }
    else { Write-Host 'No se pudo agregar el conector a Claude Code. Dentro de Claude escribe: /plugin marketplace add Willksoft/motion-studio' -ForegroundColor Yellow }
  }
}
