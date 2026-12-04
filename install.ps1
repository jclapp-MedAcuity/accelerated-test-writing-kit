$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$copilot = Join-Path $HOME ".copilot"
New-Item -ItemType Directory -Force "$copilot\skills", "$copilot\tools", "$copilot\test-projects" | Out-Null

Copy-Item "$here\skills\*" "$copilot\skills" -Recurse -Force
Copy-Item "$here\tools\*.py" "$copilot\tools" -Force
Copy-Item "$here\tools\*.ps1" "$copilot\tools" -Force
Write-Host "Skills installed."

$py = "$copilot\tools\py"
if (-not (Test-Path "$py\python.exe")) {
  Write-Host "Setting up portable Python (for reading PDF/Word SOPs)..."
  New-Item -ItemType Directory -Force $py | Out-Null
  curl.exe -sL -o "$py\py.zip" https://www.python.org/ftp/python/3.12.7/python-3.12.7-embed-amd64.zip
  Expand-Archive "$py\py.zip" $py -Force
  (Get-Content "$py\python312._pth") -replace '#import site', 'import site' | Set-Content "$py\python312._pth"
  curl.exe -sL -o "$py\get-pip.py" https://bootstrap.pypa.io/get-pip.py
  & "$py\python.exe" "$py\get-pip.py" -q --no-warn-script-location 2>&1 | Out-Null
  & "$py\python.exe" -m pip install -q --no-warn-script-location pypdf python-docx 2>&1 | Out-Null
}
& "$py\python.exe" -c "import pypdf, docx; print('Document tools OK')"

if (-not (Test-Path "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe") -and -not (Test-Path "C:\Program Files\Google\Chrome\Application\chrome.exe")) {
  Write-Warning "Google Chrome not found; needed only to read large Figma SVG exports."
}
Write-Host "Done. Restart Copilot, then say: start test writing"
