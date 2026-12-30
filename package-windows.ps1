$ErrorActionPreference = 'Stop'
$target = Join-Path $PSScriptRoot 'release/Yeoback'
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path "$PSScriptRoot/node_modules/electron/dist/*" -Destination $target -Recurse -Force
Rename-Item -LiteralPath "$target/electron.exe" -NewName 'Yeoback.exe'
$app = Join-Path $target 'resources/app'
New-Item -ItemType Directory -Force -Path $app | Out-Null
Copy-Item -LiteralPath "$PSScriptRoot/dist","$PSScriptRoot/electron" -Destination $app -Recurse
'{"name":"yeoback-focus","version":"1.0.0","main":"electron/main.cjs"}' | Set-Content -LiteralPath "$app/package.json" -Encoding utf8
Compress-Archive -LiteralPath $target -DestinationPath "$PSScriptRoot/release/Yeoback-Windows.zip" -Force
