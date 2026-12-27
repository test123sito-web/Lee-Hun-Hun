$dir  = "C:\Interview\notes"
$utf8 = New-Object System.Text.UTF8Encoding($false)

function MdCell($v) {
    if ($null -eq $v) { return "" }
    $s = [string]$v
    $s = $s -replace '\|', '\|'
    $s = $s -replace '\r?\n', ' '
    return $s
}

function MdTable($csvPath) {
    $rows = @(Import-Csv -LiteralPath $csvPath -Encoding UTF8)
    if ($rows.Count -eq 0) { return $null }
    $cols = @($rows[0].PSObject.Properties.Name)
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("| " + (($cols | ForEach-Object { MdCell $_ }) -join " | ") + " |")
    $lines.Add("|" + (" --- |" * $cols.Count))
    foreach ($r in $rows) {
        $cells = @($cols | ForEach-Object { MdCell $r.$_ })
        $lines.Add("| " + ($cells -join " | ") + " |")
    }
    return ($lines -join "`n")
}

Get-ChildItem -LiteralPath $dir -Filter *.md -File |
    Where-Object { $_.Name -ne "INDEX.md" } |
    ForEach-Object {
        $path = $_.FullName
        $text = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8)
        $pattern = '(?s)<!-- table: (tables/[^\r\n]+?\.csv) -->\r?\n.*?<!-- /table -->'
        $new = [regex]::Replace($text, $pattern, {
            param($m)
            $rel = $m.Groups[1].Value
            $csv = Join-Path $dir ($rel -replace '/', '\')
            if (-not (Test-Path -LiteralPath $csv)) { return $m.Value }
            $table = MdTable $csv
            if ($null -eq $table) { return $m.Value }
            return "<!-- table: $rel -->`n$table`n<!-- /table -->"
        })
        if ($new -ne $text) {
            [IO.File]::WriteAllText($path, $new, $utf8)
            Write-Host "Synced table copy in $($_.Name)"
        }
    }