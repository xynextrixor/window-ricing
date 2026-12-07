function winfetch {
    param([string]$Img = "c:\icons\10.png")

    $specs = & (Get-Command winfetch -CommandType Application,ExternalScript | Select-Object -First 1) -noimage

    # Strip trailing blank lines from winfetch output
    while ($specs.Count -gt 0 -and [string]::IsNullOrWhiteSpace($specs[-1])) {
        $specs = $specs[0..($specs.Count - 2)]
    }

    # 1. Set Width (50) and Height (30)
    $width  = 50
    $height = 30
    $textOffset = $width + 4   # Keeps 3 columns of padding between image and text

    chafa --format sixels --size="${width}x${height}" "$Img"

    # 2. Move cursor up by $height rows, and right by $textOffset columns
    $esc = [char]27
    Write-Host -NoNewline "$esc[${height}A"
    foreach ($line in $specs) {
        Write-Host "$esc[${textOffset}C$line"
    }

    # 3. Push prompt right below the image without extra gap lines
    $extraLines = ($height - $specs.Count) - 1
    if ($extraLines -gt 0) {
        Write-Host ("`n" * $extraLines) -NoNewline
    }
}

# Auto-run winfetch on terminal startup
winfetch
