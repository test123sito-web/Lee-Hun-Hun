param([string]$Folder = "C:\Interview\notes")

$out  = Join-Path $Folder "_reader.html"
$docs = Get-ChildItem -LiteralPath $Folder -Filter *.md -File |
    Where-Object { $_.Name -ne "INDEX.md" -and -not $_.Name.StartsWith("_") } |
    Sort-Object LastWriteTime -Descending

if (-not $docs) {
    Write-Host "No .md files found in $Folder"
    exit 1
}

$pandoc = (Get-Command pandoc -ErrorAction SilentlyContinue).Source
if (-not $pandoc) {
    Write-Host "pandoc was not found. Run 'where pandoc' in PowerShell to check."
    exit 1
}

$nav  = New-Object System.Text.StringBuilder
$body = New-Object System.Text.StringBuilder
$i = 0
$failed = 0
foreach ($d in $docs) {
    $i++
    $label = [Net.WebUtility]::HtmlEncode([IO.Path]::GetFileNameWithoutExtension($d.Name))
    $date  = $d.LastWriteTime.ToString("yyyy-MM-dd")
    $text  = [IO.File]::ReadAllText($d.FullName, [Text.Encoding]::UTF8)
    $tmpIn  = Join-Path $env:TEMP "reader_in.md"
    $tmpOut = Join-Path $env:TEMP "reader_out.html"
    [IO.File]::WriteAllText($tmpIn, $text, (New-Object System.Text.UTF8Encoding($false)))
    & $pandoc -f gfm -t html5 -o $tmpOut $tmpIn 2> (Join-Path $env:TEMP "reader_err.txt")
    if ($LASTEXITCODE -eq 0 -and (Test-Path $tmpOut)) {
        $frag = [IO.File]::ReadAllText($tmpOut, [Text.Encoding]::UTF8)
    } else {
        $failed++
        $err = [Net.WebUtility]::HtmlEncode((Get-Content (Join-Path $env:TEMP "reader_err.txt") -Raw))
        $frag = "<p><b>Could not convert this file.</b></p><pre>$err</pre>"
    }
    [void]$nav.AppendLine("<li><a href='#doc$i'>$label</a> <small>$date</small></li>")
    [void]$body.AppendLine("<section id='doc$i'>$frag</section>")
}

$html = @"
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>Notes reader</title>
<style>
  body { font-family: "Segoe UI", sans-serif; margin: 0; display: flex; }
  nav { width: 280px; min-width: 280px; height: 100vh; overflow: auto; position: sticky; top: 0;
        background: #f4f5f7; padding: 12px; box-sizing: border-box; border-right: 1px solid #ddd; }
  nav ul { list-style: none; padding: 0; margin: 0; }
  nav li { margin: 6px 0; font-size: 13px; }
  nav small { color: #777; }
  main { padding: 20px 32px; max-width: 900px; line-height: 1.5; }
  section { border-bottom: 3px solid #ddd; padding-bottom: 24px; margin-bottom: 32px; }
  table { border-collapse: collapse; margin: 10px 0; font-size: 14px; }
  th, td { border: 1px solid #bbb; padding: 4px 8px; vertical-align: top; }
  th { background: #eee; text-align: left; }
  code { background: #f2f2f2; padding: 0 3px; }
</style></head>
<body>
<nav><h3>$i documents</h3><ul>
$($nav.ToString())
</ul></nav>
<main>
$($body.ToString())
</main>
</body></html>
"@

[IO.File]::WriteAllText($out, $html, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Built $out with $i documents, $failed failed to convert"