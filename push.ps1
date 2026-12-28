$dir    = "C:\Interview\notes"
$status = Join-Path $dir "push.status"
$log    = Join-Path $dir "push.log"
Set-Location -LiteralPath $dir
Start-Transcript -LiteralPath $log -Append -Force | Out-Null
$ok = $true
try {
    Write-Host "== Push started $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

    Write-Host "-- Refreshing table copies"
    & "$dir\sync-tables.ps1"

    Write-Host "-- Building index"
    & "$dir\make-index.ps1"

    Write-Host "-- git add"
    git add -A
    if ($LASTEXITCODE -ne 0) { throw "git add failed" }

    git diff --cached --quiet
    if ($LASTEXITCODE -ne 0) {
        Write-Host "-- git commit"
        git commit -m "update $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        if ($LASTEXITCODE -ne 0) { throw "git commit failed (see the lines above)" }
    } else {
        Write-Host "-- nothing new to commit"
    }

    Write-Host "-- git push"
    git push
    if ($LASTEXITCODE -ne 0) { throw "git push failed (see the lines above)" }
} catch {
    $ok = $false
    Write-Host "ERROR: $($_.Exception.Message)"
}
Write-Host "== Result: $(if ($ok) { 'OK' } else { 'FAIL' })"
Write-Host "== Push finished $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Stop-Transcript | Out-Null
$tmp = Join-Path $dir "push.status.tmp"
Set-Content -LiteralPath $tmp -Value $(if ($ok) { "OK" } else { "FAIL" }) -Encoding ASCII
Move-Item -LiteralPath $tmp -Destination $status -Force