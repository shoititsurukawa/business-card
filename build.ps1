# Builds the business card from card.tex. Needs MiKTeX (xelatex) installed.
# Run from PowerShell:  .\build.ps1
#
#   card-print.pdf, card-marks.pdf, card-preview.pdf/.png
#       the front of your card, from details.tex (or the placeholders if it is
#       missing). Kept out of git because they show your details.
#   card-back-print.pdf, card-back-marks.pdf, card-back-preview.pdf/.png
#       the optional back with the QR code. Also kept out of git.
#   example-preview.png, example-back-preview.png
#       front and back with the placeholders from details.example.tex, for the README.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$xelatex = (Get-Command xelatex -ErrorAction SilentlyContinue).Source
if (-not $xelatex) { $xelatex = "$env:LOCALAPPDATA\Programs\MiKTeX\miktex\bin\x64\xelatex.exe" }
$pdftoppm = Join-Path (Split-Path $xelatex) 'pdftoppm.exe'   # ships with MiKTeX

function Invoke-Card($job, $setup) {
    & $xelatex -interaction=nonstopmode -halt-on-error -jobname="$job" "$setup\input{card.tex}"
    if ($LASTEXITCODE) { throw "xelatex failed for '$job' (see $job.log)" }
}

if (-not (Test-Path details.tex)) { Write-Warning 'details.tex not found: using the placeholders' }

foreach ($side in 'front', 'back') {
    $suffix = if ($side -eq 'back') { '-back' } else { '' }
    foreach ($mode in 'print', 'marks', 'preview') {
        Invoke-Card "card$suffix-$mode" "\def\cardside{$side}\def\cardmode{$mode}"
    }
    & $pdftoppm -png -r 600 -singlefile "card$suffix-preview.pdf" "card$suffix-preview"

    Invoke-Card "example$suffix-preview" "\def\cardside{$side}\def\cardmode{preview}\def\detailsfile{details.example}"
    & $pdftoppm -png -r 300 -singlefile "example$suffix-preview.pdf" "example$suffix-preview"
    Remove-Item "example$suffix-preview.pdf"
}

Remove-Item *.aux, *.log -ErrorAction SilentlyContinue
Write-Host 'Done: card-*.pdf/.png (front), card-back-*.pdf/.png (back), example-*.png'

if ((Test-Path details.tex) -and (Select-String -Path details.tex -Pattern '/in/your-name' -Quiet)) {
    Write-Warning 'The QR code still has the PLACEHOLDER link. Set \ProfileURL in details.tex before printing the back.'
}
