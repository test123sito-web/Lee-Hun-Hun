$dir  = "C:\Interview\notes"
$web  = "https://github.com/test123sito-web/Lee-Hun-Hun/blob/main/"
$raw  = "https://raw.githubusercontent.com/test123sito-web/Lee-Hun-Hun/main/"
$skip = @("push.log", "push.status", "make-index.ps1")

$files = Get-ChildItem -LiteralPath $dir -File |
    Where-Object { $skip -notcontains $_.Name -and -not $_.Name.StartsWith("_") } |
    Sort-Object LastWriteTime -Descending

$out = New-Object System.Collections.Generic.List[string]
$out.Add("# Project index")
$out.Add("")
$out.Add("Generated " + (Get-Date -Format "yyyy-MM-dd HH:mm") + ". Each file has a GitHub link (for reading in a browser) and a raw link (for AI tools).")
$out.Add("")

foreach ($f in $files) {
    if ($f.Name -eq "INDEX.md") { continue }
    $enc = $f.Name -replace ' ', '%20'
    $title = ""
    if ($f.Extension -eq ".md") {
        $h = Select-String -LiteralPath $f.FullName -Pattern '^#\s' | Select-Object -First 1
        if ($h) { $title = $h.Line.TrimStart('#', ' ') }
    }
    $lines = (Get-Content -LiteralPath $f.FullName | Measure-Object).Count
    $out.Add("## " + $f.Name)
    $out.Add("")
    if ($title) { $out.Add("- Title: " + $title) }
    $out.Add("- Last changed: " + $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm"))
    $out.Add("- Lines: " + $lines)
    $out.Add("- GitHub: " + $web + $enc)
    $out.Add("- Raw: " + $raw + $enc)
    $out.Add("")
}

Set-Content -LiteralPath (Join-Path $dir "INDEX.md") -Value $out -Encoding UTF8