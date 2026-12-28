# Embed fluid.wasm (base64) into index.html, replacing the previous payload.
$root = $PSScriptRoot
$htmlPath = Join-Path $root "index.html"
$b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $root "fluid.wasm")))
$html = [IO.File]::ReadAllText($htmlPath, [Text.Encoding]::UTF8)
$re = [regex]'const WASM_B64 = "[^"]*";'
if (-not $re.IsMatch($html)) { throw "WASM_B64 line not found in index.html" }
$html = $re.Replace($html, 'const WASM_B64 = "' + $b64 + '";', 1)
[IO.File]::WriteAllText($htmlPath, $html, (New-Object Text.UTF8Encoding $false))
Write-Output "EMBEDDED b64_chars=$($b64.Length)"
