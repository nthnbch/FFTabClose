# Fonts

| File | Use | License |
|---|---|---|
| `unifrakturcook-bold-latin.woff2 (Latin subset)` | **Brand title only** (`--d-font-display`) | SIL OFL 1.1 |
| `inter-latin.woff2 (Latin subset)` | All other text, weights 400-800 (`--d-font-sans`) | SIL OFL 1.1 |

## Licenses

- **UnifrakturCook** by j. 'mach' wust, derived from UnifrakturMaguntia (Reserved Font Names apply). Licensed under the SIL Open Font License, Version 1.1: <https://openfontlicense.org>.
- **Inter** Copyright 2016 The Inter Project Authors (<https://github.com/rsms/inter>). Licensed under the SIL Open Font License, Version 1.1.

The OFL allows free use, embedding, redistribution and modification (including in apps), but the fonts may not be sold on their own, and modified versions must not use the Reserved Font Names. Full text: <https://openfontlicense.org/open-font-license-official-text/>. Keep this note (or the license) when you redistribute the font files.

## Web (CSS)

```css
@font-face {
  font-family: 'Inter';
  src: url('/fonts/inter-latin.woff2 (Latin subset)') format('truetype');
  font-weight: 100 900;
  font-display: swap;
}
@font-face {
  font-family: 'UnifrakturCook';
  src: url('/fonts/unifrakturcook-bold-latin.woff2 (Latin subset)') format('truetype');
  font-weight: 700;
  font-display: swap;
}
body  { font-family: var(--d-font-sans); }
.brand { font-family: var(--d-font-display); font-weight: 700; }
```

## Android (Compose)

Copy to `res/font/` with lowercase names: `inter-latin.woff2 (Latin subset)`, `unifrakturcook_bold.ttf`.

```kotlin
@OptIn(ExperimentalTextApi::class)
val InterFamily = FontFamily(
    listOf(400, 500, 600, 700, 800).map { w ->
        Font(R.font.inter_variable, weight = FontWeight(w),
             variationSettings = FontVariation.Settings(FontVariation.weight(w)))
    }
)
val BrandFamily = FontFamily(Font(R.font.unifrakturcook_bold, FontWeight.Bold))
```

Variable font weights need API 26+; on older devices Android falls back to the default weight.

## iOS

Add both files to the target, list them under `UIAppFonts` in Info.plist, then `Font.custom("Inter", size: 16)` and `Font.custom("UnifrakturCook-Bold", size: 34)`.
