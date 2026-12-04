param(
  [Parameter(Mandatory)][string]$Svg,        # path to decompressed .svg
  [Parameter(Mandatory)][string]$OutDir,     # tiles output folder
  [int]$Tile = 4500
)
# Renders a huge Figma SVG (outlined text) to full-resolution PNG tiles with headless Chrome.
# Then crop regions to ~1600x1200 (System.Drawing) and view them to read the text.
$chrome = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
New-Item -ItemType Directory -Force $OutDir | Out-Null
$svgText = [IO.File]::ReadAllText($Svg, [Text.Encoding]::UTF8).Substring(0, 400)
if ($svgText -notmatch 'width="(\d+)" height="(\d+)"') { throw "No width/height in SVG" }
$w = [int]$Matches[1]; $h = [int]$Matches[2]
$svgUrl = "file:///$($Svg -replace '\\','/')"
$prof = Join-Path $OutDir "chromeprof"   # clean profile is required, or Chrome produces no screenshot
for ($y = 0; $y -lt $h; $y += $Tile) {
  for ($x = 0; $x -lt $w; $x += $Tile) {
    $name = "t_{0}_{1}" -f ($y / $Tile), ($x / $Tile)
    $png = Join-Path $OutDir "$name.png"
    if (Test-Path $png) { continue }
    $html = Join-Path $OutDir "$name.html"
    Set-Content $html "<html><body style='margin:0;overflow:hidden'><div style='width:${Tile}px;height:${Tile}px;overflow:hidden;position:relative'><img src='$svgUrl' style='position:absolute;left:-${x}px;top:-${y}px' width='$w' height='$h'></div></body></html>"
    Start-Process $chrome -ArgumentList "--headless=new","--disable-gpu","--no-first-run","--user-data-dir=$prof","--hide-scrollbars","--window-size=$Tile,$Tile","--virtual-time-budget=40000","--screenshot=$png","file:///$($html -replace '\\','/')" -Wait -NoNewWindow 2>$null
  }
}
