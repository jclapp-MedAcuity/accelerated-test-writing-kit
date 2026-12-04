param([Parameter(Mandatory)][string]$Project)
# Lists files in <project>\inputs that INPUTS.md does not mention yet, with a suggested checklist item.
# The suggestion comes from the file name and type only. Read the file before checking an item off.
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$inputs = Join-Path $Project 'inputs'
$list = Join-Path $Project 'INPUTS.md'
New-Item -ItemType Directory -Force $inputs | Out-Null

if (-not (Test-Path $list)) {
  $tpl = @("$here\..\skills\62304-test-intake\inputs-template.md", "$HOME\.copilot\skills\62304-test-intake\inputs-template.md") | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $tpl) { throw 'inputs-template.md not found' }
  (Get-Content $tpl -Raw) -replace 'PROJECT NAME', (Split-Path $Project -Leaf) | Set-Content $list -Encoding UTF8
  Write-Output "CREATED`t$list"
}

$known = Get-Content $list -Raw
$rules = @(
  @{ n = 7; re = 'approved|baseline|golden|reference.?test|sample.?test|example.?test' },
  @{ n = 6; re = 'qtest|xray|testrail|polarion|jama|helix|azure|\balm\b|test.?case|testcase|test.?export|import.?template' },
  @{ n = 5; re = 'risk|hazard|fmea|harm' },
  @{ n = 4; re = 'stor(y|ies)|confluence|acceptance|epic|\.mht' },
  @{ n = 3; re = '\bsop\b|work.?instruction|\bwi\b|procedure|policy|gsm|template' },
  @{ n = 2; re = 'figma|screen|\bui\b|design|mockup|wireframe|\.svg|\.svg\.gz|\.png|\.jpe?g' },
  @{ n = 1; re = 'req|\bsrs\b|specification|\bspec\b' },
  @{ n = 9; re = 'environment|device|test.?data|account' },
  @{ n = 8; re =  'glossary|use.?case|gap|prior|previous' }
)
$base = (Resolve-Path $inputs).Path
$new = 0
Get-ChildItem $inputs -Recurse -File | ForEach-Object {
  $rel = $_.FullName.Substring($base.Length + 1)
  if ($known.Contains($rel)) { return }
  $guess = 'unknown'
  foreach ($r in $rules) { if ($rel -match $r.re) { $guess = [string]$r.n; break } }
  $new++
  Write-Output ("NEW`t{0}`titem {1}`t{2} KB" -f $rel, $guess, [math]::Round($_.Length / 1KB))
}
if ($new -eq 0) { Write-Output 'NONE' }
