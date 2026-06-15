param(
  [int]$Port = 5500
)

$url = "http://localhost:$Port/"

Start-Job -ScriptBlock {
  param($AppUrl)

  Start-Sleep -Seconds 1
  Start-Process $AppUrl
} -ArgumentList $url | Out-Null

Write-Host "Serving Exam Builder at $url"
Write-Host "Press Ctrl+C to stop the server."

py -m http.server $Port --directory $PSScriptRoot
