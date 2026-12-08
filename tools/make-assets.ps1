# Generates the README banner and the GitHub social preview image.
# Usage: powershell -ExecutionPolicy Bypass -File tools/make-assets.ps1

Add-Type -AssemblyName System.Drawing

$OutDir = Join-Path $PSScriptRoot "..\assets"
$OutDir = [IO.Path]::GetFullPath($OutDir)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function New-RoundRect([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $p.AddArc($x, $y, $d, $d, 180, 90)
    $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $p.CloseFigure()
    return $p
}

function New-Canvas([int]$w, [int]$h) {
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $rect = New-Object System.Drawing.Rectangle 0, 0, $w, $h
    $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush -ArgumentList @(
        $rect,
        [System.Drawing.Color]::FromArgb(255, 9, 13, 26),
        [System.Drawing.Color]::FromArgb(255, 30, 22, 74),
        [single]35
    )
    $g.FillRectangle($bg, $rect)
    $bg.Dispose()

    # soft glows
    $glow1 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(38, 139, 92, 246))
    $g.FillEllipse($glow1, $w * 0.62, -$h * 0.55, $w * 0.75, $w * 0.75)
    $glow1.Dispose()
    $glow2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(30, 45, 212, 191))
    $g.FillEllipse($glow2, -$w * 0.25, $h * 0.55, $w * 0.6, $w * 0.6)
    $glow2.Dispose()
    return @{ Bitmap = $bmp; Graphics = $g }
}

function Add-Chip($g, [string]$text, [float]$x, [float]$y, [System.Drawing.Color]$color) {
    $font = New-Object System.Drawing.Font "Segoe UI Semibold", 20
    $size = $g.MeasureString($text, $font)
    $w = $size.Width + 46
    $h = $size.Height + 16
    $path = New-RoundRect $x $y $w $h ($h / 2)
    $fill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(28, $color.R, $color.G, $color.B))
    $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(90, $color.R, $color.G, $color.B)), 2
    $g.FillPath($fill, $path)
    $g.DrawPath($pen, $path)
    $txtBrush = New-Object System.Drawing.SolidBrush $color
    $g.DrawString($text, $font, $txtBrush, $x + 23, $y + 8)
    $fill.Dispose(); $pen.Dispose(); $txtBrush.Dispose(); $font.Dispose(); $path.Dispose()
    return $w
}

function Add-Bubble($g, [string]$text, [float]$x, [float]$y, [float]$maxW, [bool]$mine) {
    $font = New-Object System.Drawing.Font "Segoe UI", 24
    $size = $g.MeasureString($text, $font, [int]$maxW)
    $w = [Math]::Min($maxW, $size.Width) + 56
    $h = $size.Height + 40
    $path = New-RoundRect $x $y $w $h 24
    if ($mine) {
        $fill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 99, 88, 235))
        $txt = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
    } else {
        $fill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 30, 41, 59))
        $txt = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 226, 232, 240))
    }
    $g.FillPath($fill, $path)
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = [System.Drawing.StringAlignment]::Near
    $rect = New-Object System.Drawing.RectangleF ($x + 28), ($y + 20), ($w - 56), ($h - 40)
    $g.DrawString($text, $font, $txt, $rect, $sf)
    $fill.Dispose(); $txt.Dispose(); $font.Dispose(); $path.Dispose(); $sf.Dispose()
    return $h
}

function Add-Brand($g, [int]$w, [int]$h) {
    $font = New-Object System.Drawing.Font "Segoe UI Semibold", 18
    $brush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 148, 163, 184))
    $text = "github.com/shahidiamshahid94/tanglish-chat"
    $size = $g.MeasureString($text, $font)
    $g.DrawString($text, $font, $brush, ($w - $size.Width) / 2, $h - 60)
    $brush.Dispose(); $font.Dispose()
}

# ---------- Social preview: 1280 x 640 ----------
$s = New-Canvas 1280 640
$g = $s.Graphics
$labelFont = New-Object System.Drawing.Font "Segoe UI Semibold", 16
$labelBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 45, 212, 191))
$g.DrawString("A I   A G E N T   S K I L L", $labelFont, $labelBrush, 84, 96)
$labelFont.Dispose(); $labelBrush.Dispose()

$titleFont = New-Object System.Drawing.Font "Segoe UI", 88, ([System.Drawing.FontStyle]::Bold)
$titleBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 248, 250, 252))
$g.DrawString("Tanglish", $titleFont, $titleBrush, 78, 136)
$g.DrawString("Chat", $titleFont, $titleBrush, 78, 252)
$titleFont.Dispose(); $titleBrush.Dispose()

$subFont = New-Object System.Drawing.Font "Segoe UI", 26
$subBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 203, 213, 225))
$g.DrawString("Understand and reply in Tamil + English.", $subFont, $subBrush, 84, 390)
$subFont.Dispose(); $subBrush.Dispose()

$x = 84.0
foreach ($chip in @(
    @{ T = "Tamil"; C = [System.Drawing.Color]::FromArgb(255, 45, 212, 191) },
    @{ T = "Tanglish"; C = [System.Drawing.Color]::FromArgb(255, 167, 139, 250) },
    @{ T = "Open Source"; C = [System.Drawing.Color]::FromArgb(255, 251, 191, 36) }
)) {
    $x += (Add-Chip $g $chip.T $x 462 $chip.C) + 18
}

# chat bubbles on the right
$bubbleX = 760.0
Add-Bubble $g "enna panra bro?" $bubbleX 148 300 $false | Out-Null
Add-Bubble $g "Seri bro. Sollu, naan help panren." ($bubbleX + 24) 300 330 $true | Out-Null
Add-Bubble $g "Tanglish la pesalam" ($bubbleX + 70) 460 280 $false | Out-Null

Add-Brand $g 1280 640
$s.Bitmap.Save((Join-Path $OutDir "social-preview.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $s.Bitmap.Dispose()

# ---------- README banner: 1600 x 420 ----------
$b = New-Canvas 1600 420
$g = $b.Graphics
$titleFont = New-Object System.Drawing.Font "Segoe UI", 72, ([System.Drawing.FontStyle]::Bold)
$titleBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 248, 250, 252))
$g.DrawString("Tanglish Chat", $titleFont, $titleBrush, 84, 86)
$titleFont.Dispose(); $titleBrush.Dispose()

$subFont = New-Object System.Drawing.Font "Segoe UI", 26
$subBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 203, 213, 225))
$g.DrawString("AI agent skill for natural Tamil + English replies", $subFont, $subBrush, 88, 196)
$subFont.Dispose(); $subBrush.Dispose()

$x = 88.0
foreach ($chip in @(
    @{ T = "Tamil"; C = [System.Drawing.Color]::FromArgb(255, 45, 212, 191) },
    @{ T = "Tanglish"; C = [System.Drawing.Color]::FromArgb(255, 167, 139, 250) },
    @{ T = "MIT"; C = [System.Drawing.Color]::FromArgb(255, 251, 191, 36) }
)) {
    $x += (Add-Chip $g $chip.T $x 266 $chip.C) + 18
}

$b.Bitmap.Save((Join-Path $OutDir "banner.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $b.Bitmap.Dispose()

"Saved assets to $OutDir"
