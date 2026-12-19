<#
.SYNOPSIS
  Draws assets/social_preview.png (1280x640), a plain title card for the repo.

.DESCRIPTION
  Uses System.Drawing (Windows PowerShell or PowerShell 7 on Windows).
  It is a title card only. It does not show a real render or any evidence.
  Left icon: one box + one cylinder (the "boxy" result).
  Right icon: the same silhouette built from layered shapes (a kit).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts/make_social_preview.ps1
#>
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
$outDir = Join-Path $root 'assets'
New-Item -ItemType Directory -Force $outDir | Out-Null
$out = Join-Path $outDir 'social_preview.png'

$W = 1280; $H = 640
$bmp = New-Object System.Drawing.Bitmap $W, $H
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'
$g.TextRenderingHint = 'AntiAliasGridFit'

function Brush($hex) { New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($hex)) }
function Pen($hex, $w) { New-Object System.Drawing.Pen ([System.Drawing.ColorTranslator]::FromHtml($hex)), $w }

# background
$g.FillRectangle((Brush '#14171f'), 0, 0, $W, $H)
$g.FillRectangle((Brush '#e8943a'), 0, 0, 14, $H)

# title text
$fTitle = New-Object System.Drawing.Font 'Segoe UI', 64, ([System.Drawing.FontStyle]::Bold), 'Pixel'
$fSub = New-Object System.Drawing.Font 'Segoe UI', 30, ([System.Drawing.FontStyle]::Regular), 'Pixel'
$fSmall = New-Object System.Drawing.Font 'Segoe UI', 22, ([System.Drawing.FontStyle]::Regular), 'Pixel'
$g.DrawString('Roblox Kitbash Method', $fTitle, (Brush '#f4f5f7'), 70, 80)
$g.DrawString('A parts-kit method for Claude Code and Codex', $fSub, (Brush '#c9ced8'), 74, 185)

# icon panel
$g.FillRectangle((Brush '#1d222d'), 70, 270, 1140, 300)

# left icon: one box + one cylinder (boxy)
$grey = Brush '#6b7280'
$g.FillRectangle($grey, 150, 400, 260, 110)               # base box
$g.FillEllipse($grey, 245, 330, 70, 70)                   # head blob (single shape)
$g.FillRectangle($grey, 300, 352, 190, 26)                # barrel cylinder (side view)
$g.FillEllipse($grey, 480, 352, 14, 26)
$g.DrawString('box + cylinder', $fSmall, (Brush '#9aa1ad'), 190, 520)

# arrow
$g.DrawLine((Pen '#e8943a' 6), 585, 440, 665, 440)
$g.FillPolygon((Brush '#e8943a'), @(
  (New-Object System.Drawing.Point 665, 420), (New-Object System.Drawing.Point 695, 440), (New-Object System.Drawing.Point 665, 460)))

# right icon: layered kit shapes
$c1 = Brush '#e8943a'; $c2 = Brush '#c9ced8'; $c3 = Brush '#8b93a3'; $c4 = Brush '#4b5262'
$g.FillRectangle($c4, 760, 470, 300, 40)                  # wide low base
$g.FillRectangle($c3, 790, 445, 240, 30)                  # base step
$g.FillEllipse($c2, 830, 425, 160, 36)                    # swivel ring
$g.FillRectangle($c1, 845, 355, 130, 80)                  # head shell
$g.FillRectangle($c3, 860, 335, 60, 24)                   # sensor / top plate
$g.FillRectangle($c2, 975, 385, 140, 14)                  # thin long barrel
$g.FillRectangle($c4, 1000, 378, 14, 28)                  # barrel collar
$g.FillRectangle($c4, 1050, 378, 14, 28)                  # barrel collar
$g.FillRectangle($c4, 1110, 380, 30, 24)                  # muzzle brake
$g.DrawString('layered kit parts', $fSmall, (Brush '#9aa1ad'), 850, 520)

# footer note
$g.DrawString('Title card only. Not a render.', $fSmall, (Brush '#6b7280'), 74, 590)

$g.Dispose()
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Host "Wrote $out ($W x $H)"
