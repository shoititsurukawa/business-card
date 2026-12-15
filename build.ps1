# Builds the business card from card.tex. Needs MiKTeX (xelatex) installed.
# Run from PowerShell:  .\build.ps1
#
#   card-print.pdf, card-marks.pdf, card-preview.pdf/.png
#       your card, from details.tex (or the placeholders if it is missing).
#       These are kept out of git because they show your details.
#   example-preview.png
#       the card with the placeholders from details.example.tex, for the README.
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
foreach ($mode in 'print', 'marks', 'preview') { Invoke-Card "card-$mode" "\def\cardmode{$mode}" }
& $pdftoppm -png -r 600 -singlefile card-preview.pdf card-preview

Invoke-Card 'example-preview' '\def\cardmode{preview}\def\detailsfile{details.example}'
& $pdftoppm -png -r 300 -singlefile example-preview.pdf example-preview
Remove-Item example-preview.pdf

Remove-Item *.aux, *.log -ErrorAction SilentlyContinue
Write-Host 'Done: card-print.pdf, card-marks.pdf, card-preview.pdf/.png, example-preview.png'
