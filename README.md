# Business card

A business card inspired by Patrick Bateman's card in *American Psycho* (2000):
bone-coloured cotton stock, black letterpress, Garamond capitals and small caps.
This version is cleaned up: properly centred, even letter-spacing, no typos.

![Front, with placeholder details](example-preview.png)

![Optional back, with a placeholder QR code](example-back-preview.png)

## Specifications

| Item | Details |
|---|---|
| Size | 86 × 50 mm (credit-card width, fits wallet slots), no bleed |
| Margins | 5 mm on all sides |
| Typeface | EB Garamond Medium, caps + small caps, old-style figures |
| Ink | 1 colour, 100 % K (black) |
| Printing | Letterpress, deep impression on the front |
| Back | Optional: 25 mm QR code, error correction level M or better |
| Paper | Ecru/cream cotton stock, ~600 g/m² (e.g. Crane's Lettra Ecru) |

## Your details

The text on the card comes from `details.tex`, which is in `.gitignore` so
your phone number and e-mail never reach GitHub. To set it up, copy
`details.example.tex` to `details.tex` and edit it. Without `details.tex`, the
card is built with the placeholders.

The QR code on the back holds `\ProfileURL` from the same file. Replace the
placeholder link, then scan a test print at real size before ordering.

## Building

Needs [MiKTeX](https://miktex.org/) (XeLaTeX) with the `ebgaramond` and
`qrcode` packages.
From PowerShell:

```powershell
.\build.ps1
```

| Output | Use |
|---|---|
| `card-print.pdf` | Trim size, black only: send this to the printer. |
| `card-marks.pdf` | Same card on a larger sheet with crop marks. |
| `card-preview.pdf` / `.png` | On-screen mock-up on bone paper (not for printing). |
| `card-back-*` | The same files for the optional back. |
| `example-preview.png`, `example-back-preview.png` | Front and back with placeholder details, shown above. |

Only the `example-*` images are committed; the other outputs contain your
details and stay local.
