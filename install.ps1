param(
  [string]$ConfigDir = (Join-Path $HOME ".config/opencode"),
  [switch]$WithPlugins,
  [switch]$Force
)

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$srcRoot = Join-Path $repo "opencode"

function Copy-Files {
  param([string]$Source, [string]$Destination, [string]$Filter = "*")
  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  Get-ChildItem $Source -File -Filter $Filter | ForEach-Object {
    $dest = Join-Path $Destination $_.Name
    if ((Test-Path $dest) -and -not $Force) {
      Write-Output "skip  $dest"
      return
    }
    Copy-Item $_.FullName $dest -Force
    Write-Output "copy  $dest"
  }
}

Copy-Files (Join-Path $srcRoot "agents") (Join-Path $ConfigDir "agents") "*.md"
Copy-Files (Join-Path $srcRoot "commands") (Join-Path $ConfigDir "commands") "*.md"

Get-ChildItem (Join-Path $srcRoot "skills") -Directory | ForEach-Object {
  $dest = Join-Path (Join-Path $ConfigDir "skills") $_.Name
  if ((Test-Path $dest) -and -not $Force) {
    Write-Output "skip  $dest"
    return
  }
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  Copy-Item (Join-Path $_.FullName "*") $dest -Recurse -Force
  Write-Output "copy  $dest"
}

if ($WithPlugins) {
  & opencode plugin add "@dietrichgebert/ponytail"
  & opencode plugin add "@tarquinen/opencode-dcp@latest"
  & opencode plugin add "cc-safety-net@latest"
}

Write-Output ""
Write-Output "Done. Edit the model lines in $ConfigDir\agents\* before using the agents, then run: opencode reload"
