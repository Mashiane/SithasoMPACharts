# SithasoMPACharts

**SithasoMPACharts** (`v10.20`) is a native Android charting component for **B4A** (Basic4android), built on [MPAndroidChart 4.0.1](https://github.com/PhilJay/MPAndroidChart).

It wraps MPAndroidChart in a single permanent B4A custom view (`FrameLayout` host), allowing you to switch chart types at runtime, configure styling in the Visual Designer or code, and supply data using standard B4A arrays, `List`, and `Map` via the DataSet API—with no JSON required.

### Highlights
- **11 Chart Types**: Line, Area, Column, Horizontal Bar, Pie, Donut, Scatter, Bubble, Radar, Candlestick, Combo, Polar Area (Nightingale Rose), and Radial Progress Rings.
- **Full B4A API Surface**: `250` Designer properties, `258` runtime properties, `684` methods, `131` constants, and `11` interactive touch/gesture events.
- **Built-in Styling & Themes**: `7` presets (`Default`, `Nightfall`, `Nightfall Dark`, `Material`, `Pastel`, `Cyberpunk`, `Liberty`), custom palettes, gradients, pill-shaped bars, rounded pie slices, and custom center text/images.
- **Interactive & Export Ready**: Zoom, pan, fling, programmatic highlighting, limit lines, `28` animation easing modes, realtime streaming, and PNG/JPEG bitmap & gallery export.

---

## What's Included

| Item | Description |
| :--- | :--- |
| [`library/`](./library/) | B4A library (`SithasoMPACharts.jar`, `SithasoMPACharts.xml`), dependencies (`mpChartLib.jar`, `kotlin-stdlib-2.0.21.jar`), and [`PROGUARD.txt`](./library/PROGUARD.txt) keep rules. **SithasoMPACharts is donationware** — certificates of appreciation are welcome via [PayPal](https://paypal.me/anelembanga) |
| [`demo/`](./demo/) | Complete runnable B4A demo project (`SithasoMPAChartsDemo.b4a`, `frmExample001`–`frmExample127`, `frmChallenge01`–`frmChallenge06`, `Files/`) |
| [`SithasoMPAChartsDemo.apk`](./SithasoMPAChartsDemo.apk) | Standalone Android demo APK showcasing all **133** examples |
| [`book/`](./book/) | Developer guide (`EPUB`, `DOCX`, `PDF`) covering the DataSet API with `169` embedded screenshots and diagrams |
| [`skills/`](./skills/) | Distributable coding-agent skill package (`SKILL.md`) |

---

## Supported Chart Types

Set `Chart.ChartType` using the library constants:

| Constant | Value | Chart Style |
| :--- | :---: | :--- |
| `CHART_LINE` | `0` | Line chart (set `DrawFilledEnabled = True` for Area) |
| `CHART_COLUMN` | `1` | Vertical grouped or stacked column chart |
| `CHART_BAR` | `2` | Horizontal grouped or stacked bar chart |
| `CHART_PIE` | `3` | Pie or Donut chart (`IsDonut`, `HoleRadius`, `MaxAngle` for half-donut gauges) |
| `CHART_SCATTER` | `4` | Scatter plot with configurable marker shapes |
| `CHART_BUBBLE` | `5` | Bubble chart with sized markers |
| `CHART_RADAR` | `6` | Radar / spider chart |
| `CHART_COMBO` | `7` | Multi-layer overlay (bar, line, scatter, bubble, candle) |
| `CHART_CANDLE` | `8` | Candlestick / OHLC financial chart |
| `CHART_POLAR_AREA` | `9` | Polar area / Nightingale rose chart |
| `CHART_RADIAL` | `10` | Concentric radial gauge / progress rings (`0`–`100` per series) |

---

## Getting Started (B4A Integration)

### 1. Install the Library
Copy all `.jar` and `.xml` files from [`library/`](./library/) (`SithasoMPACharts.jar`, `SithasoMPACharts.xml`, `mpChartLib.jar`, `kotlin-stdlib-2.0.21.jar`) into your B4A **Additional Libraries** folder (e.g. `C:\b4a\libraries`), then refresh the **Libraries Manager** tab in the B4A IDE and select **SithasoMPACharts**.

### 2. Add Required Project Attributes
MPAndroidChart is distributed locally rather than through `b4a_remote`, so add `#AdditionalJar` attributes to your `Main` module:

```basic
#Region Project Attributes
    #AdditionalJar: mpChartLib
    #AdditionalJar: kotlin-stdlib-2.0.21
#End Region
```

### 3. Quick Start
Add `SithasoMPACharts` in the Visual Designer or initialize it in code:

```basic
Sub Globals
    Private Chart As SithasoMPACharts
End Sub

Sub Activity_Create(FirstTime As Boolean)
    Chart.Initialize("Chart")
    Activity.AddView(Chart, 0, 0, 100%x, 300dip)

    Chart.BeginUpdate
    Chart.ChartType = Chart.CHART_LINE
    Chart.Title = "Monthly Visitors"
    Chart.ShowTitle = True
    Chart.LineMode = Chart.MODE_CUBIC_BEZIER

    Dim DS0 As Int = Chart.AddDataSet("Visitors", 0)
    Chart.AddLabels(Array As String("Jan", "Feb", "Mar", "Apr", "May", "Jun"))
    Chart.AddValues(DS0, Array As Double(12, 19, 15, 28, 24, 35))
    Chart.EndUpdate
End Sub
```

### 4. Release Builds (R8 / ProGuard)
B4A invokes wrapper methods reflectively. For minified release builds, include the rules from [`library/PROGUARD.txt`](./library/PROGUARD.txt) in your project's `proguard-user.conf` to prevent `NoSuchMethodError` at runtime.

---

## Demo App & Gallery (133 Examples)

[`SithasoMPAChartsDemo.apk`](./SithasoMPAChartsDemo.apk) bundles **127 interactive examples** (`frmExample001`–`frmExample127`) plus **6 book challenge solutions** (`frmChallenge01`–`frmChallenge06`) covering:

- **Core Chart Types**: Line, Area, Column, Horizontal Bar, Pie, Donut, Half Donut Gauge, Nightingale Rose, Polar Area, Scatter, Bubble, Radar, Candlestick, Combo, and Concentric Radial Gauges.
- **Multi-Series & Layout**: Grouped columns, stacked columns & bars, pill-shaped bars, dual Y-axes, and multi-layer combo charts.
- **Axes, Grid & Formatting**: Dashed grid lines, axis granularity, `IgnoreZero` filtering, limit lines, rotated labels, currency/unit prefixes & suffixes, thousand separators, and stepped lines.
- **Themes & Interactivity**: All 7 built-in themes, eased entrance animations (including Bounce), realtime streaming, programmatic highlighting, pill markers, and slice leader lines.

### Installation

**Via ADB:**
```bash
adb install -r SithasoMPAChartsDemo.apk
adb shell am start -n com.sithaso.mpacharts/.main
```

**Directly on Android:**
1. Copy or download `SithasoMPAChartsDemo.apk` onto your device.
2. Open it from your file manager or browser downloads (allow **Install unknown apps** if prompted).
3. Tap **Install**, then **Open**.

### APK Details

| Property | Value |
| :--- | :--- |
| **Filename** | [`SithasoMPAChartsDemo.apk`](./SithasoMPAChartsDemo.apk) |
| **Package Name** | `com.sithaso.mpacharts` |
| **Application Label** | `SithasoMPACharts Demo` |
| **Library Version** | `10.20` |
| **App Version Name** | `2.0` (`VersionCode: 1`) |
| **Build Type** | Standard build (debug-key signed) |
| **File Size** | 1,369,274 bytes (1.31 MB) |
| **Minimum / Target SDK** | Android 6.0 (API 23) / Android 15 (API 35) |
| **SHA-256 Checksum** | `6583FE454E2BD49F8329028BC41516F919AE71C44BCC2789F54EE04C27999E46` |

---

## Documentation, Support & Agent Skill

- **B4X Forum Thread**: [SithasoMPACharts - a MPAndroidChart 4+ Wrap | B4X Programming Forum](https://www.b4x.com/android/forum/threads/sithasompacharts-a-mpandroidchart-4-wrap.172242/)
- **AI Coding Skills Write-Up**: [How I Built and Tested AI Coding Skills for SithasoMPACharts | B4X Programming Forum](https://www.b4x.com/android/forum/threads/how-i-built-and-tested-ai-coding-skills-for-sithasompacharts.172692/)
- **Developer Guide ([`book/`](./book/))**: Available in `EPUB`, `DOCX`, and `PDF` formats, covering the DataSet API with `169` embedded screenshots and diagrams.
- **Coding Agent Skill ([`skills/`](./skills/))**: Copy [`skills/`](./skills/) into your coding agent's skills directory as `sithasompacharts/`. It targets the DataSet API, calls `ResetProperties` before reusing a chart, and aligns with the 133-example demo pack.

---

## Changelog: v10.20 vs v10.19

API surface expanded from the previous `dist` `10.19` snapshot (`614` methods, `238` runtime properties, `229` Designer properties, `122` constants) to **`10.20`** (`684` methods, `258` runtime properties, `250` Designer properties, `131` constants):

- **Per-DataSet Configuration & Inspection**: `SetDataSetType`, `GetDataSetType`, `SetDataSetVisible`, `GetDataSetVisible`, `SetDataSetYAxis`, `GetDataSetYAxis`, `SetDataSetName`, `SetDataSetLineWidth`, `SetDataSetLineMode`, `SetDataSetLineStyle`, `SetDataSetDashPattern`, `SetDataSetCubicIntensity`, `SetDataSetPointRadius`, `SetDataSetShowPoints`, `SetDataSetShowValues`, `SetDataSetMarkerShape`, `SetDataSetMarkerFilled`, `SetDataSetFillVisible`, `SetDataSetFillColor`, `SetDataSetFillAlpha`, `SetDataSetFillGradient`, `SetDataSetFillBaseline`, `SetDataSetValueLabelColor`, `SetDataSetValueLabelSize`, `SetDataSetCandleColors`, `SetDataSetHighlightColor`, `SetDataSetHighlightEnabled`.
- **Chart Control & Animation Methods**: `AnimateValue`, `CenterViewToY`, `RemoveLimitLine`.
- **New Runtime & Designer Properties (+20 runtime / +21 Designer)**:
  - **Bars & Axes**: `FitBars`, `YLabelAngle`, `GridLineWidth`, `AxisMinLabels`, `AxisMaxLabels`.
  - **Pie & Line Points**: `DrawCenterText`, `CircleHoleColor`, `RoundedSlicesReversed`, `AutomaticallyDisableSliceSpacing`, `TransparentCircleClippedToSlices`.
  - **Candlestick**: `CandleShadowColorSameAsCandle`.
  - **Highlighting**: `DrawHorizontalHighlightIndicator`, `DrawVerticalHighlightIndicator`, `HighlightColor`, `HighlightLineWidth`, `HorizontalHighlightSpan`, `VerticalHighlightSpan`.
  - **Viewport & Interaction**: `ClipDataToContent`, `DecimationEnabled`, `PinchZoom`.
- **New Constants (+9)**:
  - **Series Types**: `SERIES_DEFAULT`, `SERIES_LINE`, `SERIES_BAR`, `SERIES_SCATTER`, `SERIES_BUBBLE`, `SERIES_CANDLE`.
  - **Highlight Spans**: `HIGHLIGHT_SPAN_FULL`, `HIGHLIGHT_SPAN_TO_ENTRY`, `HIGHLIGHT_SPAN_FROM_ENTRY`.
- **Version Metadata**: Updated `@Version(10.20f)` and `GetVersion()` (`"SithasoMPACharts 10.20 / MPAndroidChart 4.0.1"`).

---

## Credits & License

- **MPAndroidChart (`4.0.1`)**: This product includes software developed by **Philipp Jahoda** and the [MPAndroidChart contributors](https://github.com/PhilJay/MPAndroidChart).
  - Copyright 2014–2026 Philipp Jahoda.
  - Licensed under the [Apache License, Version 2.0](https://www.apache.org/licenses/LICENSE-2.0).
