$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$css = Join-Path $root 'assets/style.css'
if (!(Test-Path $css)) { throw 'Place this script in the extracted website folder next to index.html.' }
$dir = Join-Path $root 'assets/fonts'
New-Item -ItemType Directory -Force $dir | Out-Null
$base = 'https://raw.githubusercontent.com/google/fonts/main/ofl/ibmplexsans/'
Invoke-WebRequest -UseBasicParsing ($base + 'IBMPlexSans%5Bwdth%2Cwght%5D.ttf') -OutFile (Join-Path $dir 'IBMPlexSans.ttf')
Invoke-WebRequest -UseBasicParsing ($base + 'IBMPlexSans-Italic%5Bwdth%2Cwght%5D.ttf') -OutFile (Join-Path $dir 'IBMPlexSans-Italic.ttf')
Invoke-WebRequest -UseBasicParsing ($base + 'OFL.txt') -OutFile (Join-Path $dir 'OFL.txt')
$faces = @'
@font-face{font-family:'IBM Plex Sans';src:url('fonts/IBMPlexSans.ttf') format('truetype');font-style:normal;font-weight:100 700;font-display:swap;}
@font-face{font-family:'IBM Plex Sans';src:url('fonts/IBMPlexSans-Italic.ttf') format('truetype');font-style:italic;font-weight:100 700;font-display:swap;}
'@
$s = [IO.File]::ReadAllText($css)
$pattern = '@import\s+url\("https://fonts\.googleapis\.com/[^"\r\n]+"\);'
if ($s -notmatch $pattern) { throw 'Expected Google Fonts import not found; stylesheet left unchanged.' }
$s = [regex]::Replace($s,$pattern,$faces)
[IO.File]::WriteAllText($css,$s,(New-Object System.Text.UTF8Encoding($false)))
Write-Host 'Done. Refresh the website with cache disabled to verify local fonts.'
