# COO Engine installer for Windows. Paste this into PowerShell:
#   irm https://raw.githubusercontent.com/7pp9gww8zn-jpg/dokimos-coo-engine/main/install.ps1 | iex
# It installs or updates the COO Engine in your user folder (COO-Engine) and opens it
# in Claude Code or Codex. Your notes in COO-Engine\your-work are never changed.
# Written for Windows PowerShell 5.1. It uses `return`, not `exit`, because exit would close the window.
& {
  $ErrorActionPreference = 'Stop'
  $repoZip = 'https://github.com/7pp9gww8zn-jpg/dokimos-coo-engine/archive/refs/heads/main.zip'
  # COO_ENGINE_DIR and COO_ENGINE_NO_START exist for testing only.
  $dir = if ($env:COO_ENGINE_DIR) { $env:COO_ENGINE_DIR } else { Join-Path $HOME 'COO-Engine' }

  function Find-Tool([string]$name, [string]$fallback) {
    # Applications only, so an npm .ps1 shim that the execution policy would block is never picked.
    $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) { return $cmd.Path }
    if ($fallback -and (Test-Path $fallback)) { return $fallback }
    return $null
  }
  $claude = Find-Tool 'claude' (Join-Path $HOME '.local\bin\claude.exe')
  $codex = Find-Tool 'codex' ''

  if (-not $claude -and -not $codex) {
    Write-Host ''
    Write-Host 'Claude Code or Codex is not installed yet, or this window was opened before you installed it.' -ForegroundColor Yellow
    Write-Host 'Install one of them, close this window, open a new PowerShell window, then paste the COO Engine command again.'
    Write-Host '  Claude Code (Claude Pro):  irm https://claude.ai/install.ps1 | iex'
    Write-Host '  Codex (ChatGPT Plus):      irm https://chatgpt.com/codex/install.ps1 | iex'
    return
  }

  Write-Host 'Downloading the COO Engine...'
  $tmp = Join-Path ([IO.Path]::GetTempPath()) ('coo-engine-' + [guid]::NewGuid().ToString('N'))
  try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    New-Item -ItemType Directory -Path $tmp | Out-Null
    $zip = Join-Path $tmp 'coo-engine.zip'
    Invoke-WebRequest -Uri $repoZip -OutFile $zip -UseBasicParsing
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $src = (Get-ChildItem -Path $tmp -Directory | Select-Object -First 1).FullName
    if (-not $src -or -not (Test-Path (Join-Path $src 'coo-engine.md'))) { throw 'the download was incomplete' }

    # Copy file by file so an update overwrites the engine and never touches your-work.
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $workExists = Test-Path (Join-Path $dir 'your-work')
    foreach ($file in Get-ChildItem -Path $src -Recurse -File -Force) {
      $rel = $file.FullName.Substring($src.Length).TrimStart('\', '/')
      if ($workExists -and $rel -like 'your-work*') { continue }
      $target = Join-Path $dir $rel
      $parent = Split-Path $target -Parent
      if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
      Copy-Item -LiteralPath $file.FullName -Destination $target -Force
    }
  } catch {
    Write-Host ''
    Write-Host "The COO Engine could not be installed ($($_.Exception.Message))." -ForegroundColor Red
    Write-Host 'Check your internet connection and paste the command again. Still stuck? Reply to any of our emails with a screenshot of this window.'
    return
  } finally {
    Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
  }

  Write-Host "Your COO Engine is in $dir" -ForegroundColor Green
  if ($env:COO_ENGINE_NO_START) { return }
  Set-Location $dir
  Write-Host 'If it asks whether you trust this folder, choose Yes. If it does not start on its own, type start and press Enter.'
  if ($claude) {
    if ($codex) { Write-Host 'Opening it in Claude Code. To use Codex instead, close it and type:  cd ~\COO-Engine; codex start' }
    Write-Host 'If nothing opens, type:  cd ~\COO-Engine; claude start'
    & $claude 'start'
  } else {
    Write-Host 'If nothing opens, type:  cd ~\COO-Engine; codex start'
    & $codex 'start'
  }
}
