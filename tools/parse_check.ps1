# Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
# -Client lets the control run point this at a throwaway project containing a deliberately broken script.
param([string]$Client = '')
$root = Split-Path -Parent $PSScriptRoot
$client = if ($Client) { $Client } else { Join-Path $root 'client' }
# Normalise to the long path so res:// paths are computed correctly (temp folders can arrive as 8.3 short names).
$client = (Get-Item -LiteralPath $client).FullName.TrimEnd('\')
$fail = 0
Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
  $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
  $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
  if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
    $fail++
    Write-Output "FAIL $res"
    Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
  } else {
    Write-Output "ok   $res"
  }
}
if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
