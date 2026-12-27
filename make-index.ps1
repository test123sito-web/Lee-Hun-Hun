$dir  = "C:\Interview\notes"
$web  = "https://github.com/test123sito-web/Lee-Hun-Hun/blob/main/"
$raw  = "https://raw.githubusercontent.com/test123sito-web/Lee-Hun-Hun/main/"
$skipNames = @("push.log", "push.status", "push.ps1", "make-index.ps1", "INDEX.md")

function Enc([string]$rel) {
    ($rel -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
}

$files = Get-ChildItem -LiteralPath $dir -File -Recurse |
    Where-Object {
        $skipNames -notcontains $_.Name -and
        -not $_.Name.StartsWith("_") -and
        $_.FullName -notlike "*\.git\*"
        $_.Extension -ne ".ps1"
    } |
    Sort-Object LastWriteTime -Descending

$out = New-Object System.Collections.Generic.List[string]
$out.Add("# Project index")
$out.Add("")
$out.Add("Generated " + (Get-Date -Format "yyyy-MM-dd HH:mm") + ". Each file has a GitHub link (for reading in a browser) and a raw link (for AI tools). Tables are in the tables folder as CSV files.")
$out.Add("")

foreach ($f in $files) {
    $rel = $f.FullName.Substring($dir.Length + 1) -replace '\\', '/'
    $lines = @(Get-Content -LiteralPath $f.FullName)
    $info = ""

    if ($f.Extension -eq ".md") {
        $h = $lines | Where-Object { $_ -match '^#\s' } | Select-Object -First 1
        if ($h) { $info = "- Title: " + ($h -replace '^#+\s*', '') }
    }
    elseif ($f.Extension -eq ".csv") {
        $cols = if ($lines.Count -gt 0) { ($lines[0] -split ',').Count } else { 0 }
        $rowCount = [Math]::Max(0, $lines.Count - 1)
        $info = "- Table: " + $cols + " columns, " + $rowCount + " rows"
    }

    $out.Add("## " + $rel)
    $out.Add("")
    if ($info) { $out.Add($info) }
    $out.Add("- Last changed: " + $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm"))
    $out.Add("- Lines: " + $lines.Count)
    $out.Add("- GitHub: " + $web + (Enc $rel))
    $out.Add("- Raw: " + $raw + (Enc $rel))
    $out.Add("")
}

Set-Content -LiteralPath (Join-Path $dir "INDEX.md") -Value $out -Encoding UTF8