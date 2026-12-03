# Installs the heyweb program into .heyweb\bin in your user folder: the one version named in checksums.txt next
# to this file, downloaded from app.heyweb.ai and checked against the SHA-256 checksum written there. A download
# that does not match is deleted and nothing is installed. Nothing else on the computer is changed.
# For Windows PowerShell. macOS, Linux and Git Bash: install.sh.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$origin = 'https://app.heyweb.ai'
$file = 'heyweb-windows-x64.exe'
if (-not [Environment]::Is64BitOperatingSystem) { throw 'heyweb is not available for this kind of computer yet.' }

# The line for this system: "<sha256>  v<version>/<file>".
$line = Get-Content (Join-Path $PSScriptRoot 'checksums.txt') | Where-Object { $_ -match ('^[0-9a-fA-F]{64}\s+v[0-9][0-9.]*/' + [regex]::Escape($file) + '$') } | Select-Object -First 1
if (-not $line) { throw 'This version of heyweb is not available for Windows yet. Nothing was installed.' }
$want, $path = $line -split '\s+', 2
$version = ($path -split '/')[0].TrimStart('v')

$dir = Join-Path $HOME '.heyweb\bin'
$program = Join-Path $dir 'heyweb.exe'
$new = Join-Path $dir 'heyweb.new'
if ((Test-Path $program) -and ((Get-FileHash $program -Algorithm SHA256).Hash -ieq $want)) {
  Write-Output ('heyweb ' + $version + ' is already installed: ' + $program)
  return
}

New-Item -ItemType Directory -Force -Path $dir | Out-Null
try {
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  Invoke-WebRequest -UseBasicParsing -Uri ($origin + '/dl/' + $path) -OutFile $new
} catch {
  Remove-Item $new -Force -ErrorAction SilentlyContinue
  throw ('heyweb ' + $version + ' could not be downloaded from ' + $origin + '. Check the internet connection; if it keeps failing, write to hello@heyweb.ai. Nothing was installed. (' + $_.Exception.Message + ')')
}
$got = (Get-FileHash $new -Algorithm SHA256).Hash
if ($got -ine $want) {
  Remove-Item $new -Force
  throw ('The download is not heyweb ' + $version + ': its checksum is ' + $got.ToLower() + ', expected ' + $want + '. It was deleted and nothing was installed. Write to hello@heyweb.ai.')
}
# Windows does not replace a program while it runs, but lets it be moved aside.
if (Test-Path $program) {
  $old = Join-Path $dir 'heyweb.old.exe'
  Remove-Item $old -Force -ErrorAction SilentlyContinue
  Move-Item $program $old -Force
}
Move-Item $new $program -Force
Write-Output ('heyweb ' + $version + ' is installed: ' + $program + ' (checksum matches)')
Write-Output ('Next: & "' + $program + '" login')
