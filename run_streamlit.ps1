param(
    [int]$Port = 8501
)

$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

$logPath = Join-Path $PSScriptRoot "streamlit.run.log"

# Find streamlit: project-local venv (standalone repo) → legacy workspace ..\venv
# (old course layout) → whatever is on PATH (e.g. an already-activated venv).
$localStreamlit  = Join-Path $PSScriptRoot "venv\Scripts\streamlit.exe"
$legacyStreamlit = Join-Path $PSScriptRoot "..\venv\Scripts\streamlit.exe"

if (Test-Path -LiteralPath $localStreamlit) {
    $streamlitPath = $localStreamlit
}
elseif (Test-Path -LiteralPath $legacyStreamlit) {
    $streamlitPath = $legacyStreamlit
}
else {
    $streamlitPath = $null
}

if ($streamlitPath) {
    & $streamlitPath run app.py --server.port $Port --server.headless true --browser.gatherUsageStats false *> $logPath
}
else {
    streamlit run app.py --server.port $Port --server.headless true --browser.gatherUsageStats false *> $logPath
}
