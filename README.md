# Business card

A business card inspired by Patrick Bateman's card in *American Psycho* (2000):
bone-coloured cotton stock, black letterpress, Garamond capitals and small caps.
This version is cleaned up: properly centred, even letter-spacing, no typos.

![Preview with placeholder details](example-preview.png)

## Specifications

| | |
|---|---|
| Size | 90 × 50 mm (Brazilian standard), no bleed |
| Margins | 5 mm on all sides |
| Typeface | EB Garamond Medium, caps + small caps, old-style figures |
| Ink | 1 colour, 100 % K (black) |
| Printing | Letterpress, front only, deep impression |
| Paper | Ecru/cream cotton stock, ~600 g/m² (e.g. Crane's Lettra Ecru) |

## Your details

The text on the card comes from `details.tex`, which is in `.gitignore` so
your phone number and e-mail never reach GitHub. To set it up, copy
`details.example.tex` to `details.tex` and edit it. Without `details.tex`, the
card is built with the placeholders.

## Building

Needs [MiKTeX](https://miktex.org/) (XeLaTeX) with the `ebgaramond` package.
From PowerShell:

```powershell
.\build.ps1
```

| Output | Use |
|---|---|
| `card-print.pdf` | Trim size, black only: send this to the printer. |
| `card-marks.pdf` | Same card on a larger sheet with crop marks. |
| `card-preview.pdf` / `.png` | On-screen mock-up on bone paper (not for printing). |
| `example-preview.png` | The card with placeholder details, shown above. |

Only `example-preview.png` is committed; the other outputs contain your
details and stay local.
