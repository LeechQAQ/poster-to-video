$ErrorActionPreference = 'Stop'

$source = Join-Path $PSScriptRoot 'skills\poster-to-video'
$targetRoot = if ($env:CODEX_SKILLS_DIR) {
  $env:CODEX_SKILLS_DIR
} else {
  Join-Path $HOME '.codex\skills'
}
$target = Join-Path $targetRoot 'poster-to-video'

if (-not (Test-Path -LiteralPath $source)) {
  throw "Skill source not found: $source"
}

New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null
if (Test-Path -LiteralPath $target) {
  Remove-Item -LiteralPath $target -Recurse -Force
}
Copy-Item -LiteralPath $source -Destination $target -Recurse -Force

Write-Host "Installed poster-to-video skill to: $target"
Write-Host "Invoke it with: `$poster-to-video"
