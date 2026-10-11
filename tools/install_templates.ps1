# Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
# Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
$ErrorActionPreference = 'Stop'
$dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
$tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
$sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
$line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
if (-not $line) { throw 'published checksum line not found' }
$expected = ($line -split '\s+')[0].ToLower()
$actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
"expected $expected"
"actual   $actual"
if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
$dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
New-Item -ItemType Directory -Force $dest | Out-Null
$tmp = Join-Path $dir 'unpacked'
if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
Remove-Item -Recurse -Force $tmp
"installed to $dest"
Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
'TEMPLATES OK'
