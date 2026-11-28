# Complete Designer API dictionary â€” handbook v10.19

**Source:** *SithasoMPACharts: Native Android Charts for B4A Developers*, Appendix A, pp. 237–258. This reference transcribes the supplied handbook. It is not a guarantee that every member exists in an older/newer installation. The installed `SithasoMPACharts.xml` and runtime `Chart.GetVersion` remain authoritative.

The published handbook inventory is a 230-property Designer dictionary. The current workspace wrapper has 230 Designer properties and 238 runtime properties. Tables below preserve the published dictionary; newly added or changed wrapper properties are marked and must be checked against the installed XML. A dash means the handbook or source does not specify additional values or description.

## Installed v10.19 XML delta

The handbook inventory below contains 229 published Visual Designer properties. The current v10.19 workspace XML contains 230 `<designerProperty>` entries and 238 B4A `<property>` descriptors: the 230 Designer properties plus eight code-only runtime properties. This is the intended distinction between XML `<designerProperty>` metadata and XML `<property>` getter/setter descriptors; the eight code-only entries are not missing Designer properties:

| Property | XML type | XML description |
|---|---|---|
| `DragOffsetX` | Float | Horizontal drag offset |
| `DragOffsetY` | Float | Vertical drag offset |
| `DrawHoleEnabled` | Boolean | Direct toggle for the pie/donut hole, independent of `IsDonut` |
| `DrawOrder` | String | Combo draw order; comma-separated subset of BAR, BUBBLE, LINE, SCATTER, CANDLE |
| `RingCenterImage` | Object | B4A Bitmap displayed in the radial centre; pass Null to clear |
| `TouchEnabled` | Boolean | Master switch for touch gestures and taps |
| `VisibleYRangeMax` | Float | Live visible Y-window ceiling |
| `VisibleYRangeMin` | Float | Live visible Y-window floor |

These eight entries are confirmed in the current `SithasoMPACharts.xml` for class `com.sithaso.mpacharts.SithasoMPACharts`, version 10.19. Each has a Java getter/setter pair and an XML `<property>` descriptor, but no `@DesignerProperties` declaration / XML `<designerProperty>` entry. Across the full surface, all 238 XML property descriptors have a setter parameter and matching Java getter/setter pair. The handbook Appendix A dictionary is specifically its published Designer-property inventory, not a list of every code-only runtime property.

## Special runtime type contracts

- `StackLabels` is a Designer `String` field, but its Java runtime setter accepts `Object` (B4A List, String array or comma-separated String) and its getter returns a B4A List. The XML runtime property type is `Object`; this is intentional flexibility, not a missing setter.
- `RingCenterImage` is code-only (not a Visual Designer property). Its setter accepts `Object` (B4A Bitmap or Null) and its getter returns Bitmap; the XML runtime property type is `Object`.
- `Palette` is a Designer `String` field (pipe-separated colors), but its runtime property is a B4A `List`. `applyDesignerProps` and `Spec.fromProps` both accept either a List or a pipe/comma-separated String. This keeps `fieldType` within B4X's supported set (String, Int, Float, Boolean, Color).

## Reading this reference

- Types and defaults are transcribed from the handbook, not inferred from the Java engine.
- Integer values shown in ranges are documented enum encodings. In B4A code, prefer the corresponding named constant.
- Color value `0` often means a library default, transparent, or a documented fallback; consult the row description rather than assuming one universal meaning.
- In v10.19, each of the 230 Designer properties also has a Java getter/setter pair and an XML `<property>` descriptor, so it is available through B4A property syntax at runtime. The separate `<designerProperty>` entry supplies Visual Designer metadata. For another library version, verify both XML entries and the matching Java source.
- The handbook targets SithasoMPACharts v10.19, B4A 12+, Android API 23+ and MPAndroidChart 4.0.1.

## Chart identity and title row

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| BackgroundColor | Color | 0 | â€” | 0 = transparent |
| ChartType | Int | 0 | 0â€“10 | 0=Line, 1=Column, 2=Bar horizontal, 3=Pie, 4=Scatter, 5=Bubble, 6=Radar, 7=Combo, 8=CandleStick, 9=Polar Area, 10=Radial |
| CornerRadius | Float | 0 | â€” | Rounds the chart card itself; 0 = square; content clips to rounded outline |
| Elevation | Float | 0 | â€” | Shadow lift in dips; 0 = flat; shows best with BackgroundColor set |
| HeaderPaddingBottom | Float | 4 | â€” | Space below title row |
| HeaderPaddingHorizontal | Float | 12 | â€” | Left and right inset of title row |
| HeaderPaddingTop | Float | 8 | â€” | Space above title row |
| NoDataText | String | No data | â€” | â€” |
| Palette | String | "" | - | Pipe-separated series colors; empty = built-in palette. The runtime B4A property is a List. |
| ShowSubtitle | Boolean | False | â€” | â€” |
| ShowTitle | Boolean | False | â€” | â€” |
| Subtitle | String | "" | â€” | â€” |
| SubtitleBold | Boolean | False | â€” | â€” |
| SubtitleColor | Color | 0 | â€” | 0 = library default, otherwise ARGB color |
| SubtitleGravity | Int | 0 | 0 / 1 / 2 | 0=Left, 1=Center, 2=Right |
| SubtitleSize | Float | 11 | â€” | â€” |
| Theme | Int | 0 | 0â€“6 | 0=Default, 1=Nightfall Light, 2=Nightfall Dark, 3=Material, 4=Pastel, 5=Cyberpunk, 6=Liberty |
| Title | String | "" | â€” | â€” |
| TitleBold | Boolean | False | â€” | â€” |
| TitleColor | Color | 0 | â€” | 0 = library default, otherwise ARGB color |
| TitleGravity | Int | 0 | 0 / 1 / 2 | 0=Left, 1=Center, 2=Right |
| TitleSize | Float | 12 | â€” | â€” |

## Badge

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| BadgeBackgroundColor | Color | 0 | â€” | â€” |
| BadgeText | String | "" | â€” | â€” |
| BadgeTextColor | Color | 0 | â€” | â€” |

## Legend

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| LegendDirection | Int | 0 | 0 / 1 / 2 | 0=Auto, 1=Left to right, 2=Right to left |
| LegendDrawInside | Boolean | False | â€” | Draws legend over plot; takes no layout space and does not shrink chart |
| LegendEnabled | Int | 0 | 0 / 1 / 2 | 0=Auto (one series and all radial charts hide), 1=Always, 2=Never |
| LegendFontSize | Float | 10 | â€” | â€” |
| LegendForm | Int | 2 | 0 / 1 / 2 / 3 | 0=Default, 1=Square, 2=Circle, 3=Line; engine does not support ovals/custom glyphs |
| LegendFormSize | Float | 8 | â€” | â€” |
| LegendFormToTextSpace | Float | 5 | â€” | â€” |
| LegendOrientation | Int | 0 | 0 / 1 / 2 | 0=Auto by position, 1=Horizontal, 2=Vertical |
| LegendPosition | Int | 2 | 0 / 1 / 2 / 3 | 0=Right, 1=Left, 2=Bottom, 3=Top |
| LegendStackSpace | Float | 3 | â€” | â€” |
| LegendTextColor | Color | 0 | â€” | â€” |
| LegendXEntrySpace | Float | 6 | â€” | â€” |
| LegendYEntrySpace | Float | 0 | â€” | â€” |

## Axes and grid

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| AvoidFirstLastClipping | Boolean | False | â€” | â€” |
| AxisGranularity | Float | 0 | â€” | Minimum interval between axis ticks; 0=auto, 1.0=whole numbers |
| AxisLineColor | Color | 0 | â€” | â€” |
| AxisLineWidth | Float | 1 | â€” | â€” |
| AxisMaximum | Float | 999999 | â€” | Leave default for automatic scaling |
| AxisMinimum | Float | -999999 | â€” | Leave default for automatic scaling |
| AxisPrefix | String | "" | â€” | â€” |
| AxisSuffix | String | "" | â€” | â€” |
| BorderColor | Color | 0 | â€” | â€” |
| BorderWidth | Float | 1 | â€” | â€” |
| ClipValuesToContent | Boolean | False | â€” | â€” |
| Decimals | Int | -1 | -1 to 8 | -1=automatic |
| DrawAxisLine | Boolean | True | â€” | â€” |
| DrawAxisValues | Boolean | True | â€” | â€” |
| DrawBorders | Boolean | False | â€” | â€” |
| DrawDashedGrid | Boolean | False | â€” | â€” |
| DrawGrid | Boolean | True | â€” | â€” |
| DrawGridBackground | Boolean | False | â€” | â€” |
| DrawXGrid | Boolean | True | â€” | â€” |
| DrawYGrid | Boolean | True | â€” | â€” |
| DrawZeroLine | Boolean | False | â€” | â€” |
| ExtraBottomOffset | Float | 0 | â€” | â€” |
| ExtraLeftOffset | Float | 0 | â€” | â€” |
| ExtraRightOffset | Float | 0 | â€” | â€” |
| ExtraTopOffset | Float | 0 | â€” | â€” |
| ForceLabels | Boolean | False | â€” | â€” |
| GranularityEnabled | Boolean | False | â€” | â€” |
| GridBackgroundColor | Color | 0 | â€” | â€” |
| GridColor | Color | 0 | â€” | â€” |
| GridDashLength | Float | 10 | â€” | â€” |
| GridDashSpace | Float | 5 | â€” | â€” |
| InvertedY | Boolean | False | â€” | â€” |
| KeepPositionOnRotation | Boolean | False | â€” | â€” |
| LabelCount | Int | 6 | 2 to 20 | â€” |
| ShowRightAxis | Boolean | False | â€” | â€” |
| SpaceBottom | Float | 10 | â€” | â€” |
| SpaceMax | Float | 0 | â€” | â€” |
| SpaceMin | Float | 0 | â€” | â€” |
| SpaceTop | Float | 10 | â€” | â€” |
| ThousandSeparator | Boolean | False | â€” | â€” |
| XAxisPosition | Int | 0 | 0â€“4 | 0=Bottom, 1=Top, 2=Both Sides, 3=Top Inside, 4=Bottom Inside |
| XLabelAngle | Float | 0 | â€” | Clockwise degrees; negative values rotate counter-clockwise |
| XTitle | String | "" | â€” | â€” |
| XTitleColor | Color | 0 | â€” | â€” |
| XTitleSize | Float | 11 | â€” | â€” |
| YLabelPosition | Int | 0 | 0 / 1 | 0=Outside chart, 1=Inside chart |
| YTitle | String | "" | â€” | â€” |
| YTitleColor | Color | 0 | â€” | â€” |
| YTitlePosition | Int | 1 | 0 / 1 / 2 | 0=Top left, 1=Left vertical, 2=Right vertical |
| YTitleSize | Float | 11 | â€” | â€” |
| ZeroLineColor | Color | 0 | â€” | â€” |
| ZeroLineWidth | Float | 1 | â€” | â€” |

## Value labels

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| DrawValues | Boolean | False | â€” | â€” |
| ValueAlign | Int | 1 | 0 / 1 / 2 | Horizontal anchor: 0=Left, 1=Center, 2=Right; pie and radar always center |
| ValueAngle | Float | 0 | â€” | Clockwise degrees; negative values rotate counter-clockwise |
| ValueFontSize | Float | 10 | â€” | â€” |
| ValueTextColor | Color | 0 | â€” | â€” |

## Line, fill and markers

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| CircleHoleRadius | Float | -1 | â€” | -1 = half the point radius |
| CircleRadius | Float | 3 | â€” | â€” |
| CubicIntensity | Float | 0.2 | â€” | â€” |
| DrawCirclesEnabled | Boolean | True | â€” | â€” |
| DrawFilledEnabled | Boolean | False | â€” | â€” |
| DrawHighlightCircle | Boolean | False | â€” | â€” |
| FillAlpha | Int | 65 | 0 to 255 | â€” |
| FillBaseline | Float | 0 | â€” | â€” |
| FillBaselineEnabled | Boolean | False | â€” | Fills to FillBaseline instead of zero |
| FillColor | Color | 0 | â€” | 0 = reuse series color |
| FillGradient | Boolean | False | â€” | â€” |
| HighlightCircleRadius | Float | 5 | â€” | â€” |
| LineMode | Int | 2 | 0 / 1 / 2 / 3 | 0=Linear, 1=Stepped, 2=Cubic Bezier, 3=Horizontal Bezier |
| LineWidth | Float | 2 | â€” | â€” |

## Bars

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| BarBorderColor | Color | 0 | â€” | â€” |
| BarBorderWidth | Float | 0 | â€” | â€” |
| BarCornerRadius | Float | 0 | â€” | â€” |
| BarCornerStyle | Int | 0 | 0 / 1 | 0=Rounds every corner, 1=Rounds outer tip only and keeps axis foot square |
| BarGradient | Boolean | False | â€” | â€” |
| BarShadowColor | Color | 0 | â€” | â€” |
| BarSpace | Float | 0.05 | â€” | â€” |
| BarWidth | Float | 0.85 | 0.0 to 1.0 | Width relative to category slot |
| DrawBarShadow | Boolean | False | â€” | â€” |
| DrawValueAboveBar | Boolean | True | â€” | True=values above bars; False=inside |
| DrawWholeStack | Boolean | True | â€” | False=label only total on top of stacked bar |
| GroupSpace | Float | 0.2 | â€” | â€” |
| HighlightAlpha | Int | 120 | 0 to 255 | â€” |
| HighlightFullBar | Boolean | False | â€” | Tapping a stacked bar highlights the entire bar |
| PillShape | Boolean | False | â€” | Bars, columns and stacked sections as rounded pill/capsule shapes |
| Stacked | Boolean | False | â€” | False: list value is summed into one bar |
| StackGap | Float | 0 | â€” | Gap between stacked sections in dips; handbook notes 3.5 default when PillShape enabled |
| StackLabels | String | "" | â€” | Comma-separated legend labels for stacked bars |
| StackSectionsRounded | Boolean | False | â€” | Rounds every section instead of only the tip |

## Pie, donut and polar

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| BorderRadius | Float | 0 | â€” | Universal corner radius for bar corners and pie/polar slice corners in dips |
| CenterOffsetY | Float | 0 | â€” | Shifts center text block vertically; positive moves down |
| CenterSubtext | String | "" | â€” | â€” |
| CenterText | String | "" | â€” | â€” |
| DrawEntryLabels | Boolean | False | â€” | â€” |
| DrawRoundedSlices | Boolean | False | â€” | â€” |
| DrawSlicesUnderHole | Boolean | False | â€” | â€” |
| EntryLabelColor | Color | 0 | â€” | â€” |
| HoleColor | Color | 0 | â€” | â€” |
| HoleRadius | Float | 55 | 0 to 90 | â€” |
| IsDonut | Boolean | False | â€” | â€” |
| MaxAngle | Float | 360 | â€” | â€” |
| MinAngleForSlices | Float | 0 | â€” | Slices smaller than this angle still draw at this size |
| PadAngle | Float | 0 | â€” | Angular gap between pie/polar slices in degrees |
| PieHighlightColor | Color | 0 | â€” | â€” |
| PieMaxVisibleCount | Int | 0 | â€” | Hides value labels past this slice count; 0=no limit |
| RotationAngle | Float | 0 | â€” | â€” |
| RotationEnabled | Boolean | True | â€” | â€” |
| SelectionShift | Float | 9 | â€” | Distance tapped pie slice pops out |
| SliceCornerRadius | Float | 0 | â€” | Rounded corner radius for pie/polar slices in dips |
| SliceGradient | Boolean | False | â€” | â€” |
| SliceSpace | Float | 2 | â€” | â€” |
| TransparentCircleAlpha | Int | 105 | 0 to 255 | â€” |
| TransparentCircleColor | Color | 0 | â€” | â€” |
| TransparentCircleRadius | Float | 61 | â€” | â€” |
| UsePercentValues | Boolean | False | â€” | Pie values render as percentages of total |
| UseValueColorForLine | Boolean | False | â€” | â€” |
| ValueLineColor | Color | 0 | â€” | â€” |
| ValueLinePart1Length | Float | 0.3 | â€” | â€” |
| ValueLinePart1OffsetPercentage | Float | 75 | â€” | â€” |
| ValueLinePart2Length | Float | 0.4 | â€” | â€” |
| ValueLineVariableLength | Boolean | True | â€” | â€” |
| ValueLineWidth | Float | 1 | â€” | â€” |
| XValuePosition | Int | 0 | 0 / 1 | 0=Inside slice, 1=Outside with leader line |
| YValuePosition | Int | 0 | 0 / 1 | 0=Inside slice, 1=Outside with leader line |

## Scatter and bubble

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| NormalizeBubbleSize | Boolean | True | â€” | â€” |
| ScatterHoleColor | Color | 0 | â€” | â€” |
| ScatterHoleRadius | Float | 0 | â€” | â€” |
| ScatterShape | Int | 1 | 0â€“6 | 0=Square, 1=Circle, 2=Triangle, 3=Cross, 4=X, 5=Chevron Up, 6=Chevron Down |
| ScatterShapeSize | Float | 8 | â€” | â€” |

## Radar and web

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| DrawWebEnabled | Boolean | True | â€” | â€” |
| RadarCornerRadius | Float | 0 | â€” | â€” |
| RadarHaloAlpha | Int | 76 | 0 to 255 | â€” |
| RadarHaloFillColor | Color | 0 | â€” | â€” |
| RadarHaloInnerRadius | Float | 3 | â€” | â€” |
| RadarHaloOuterRadius | Float | 4 | â€” | â€” |
| RadarHaloStrokeColor | Color | 0 | â€” | â€” |
| RadarHaloStrokeWidth | Float | 2 | â€” | â€” |
| SkipWebLineCount | Int | 0 | â€” | â€” |
| WebAlpha | Int | 40 | 0 to 255 | â€” |
| WebColor | Color | 0 | â€” | â€” |
| WebColorInner | Color | 0 | â€” | 0 = mirror WebColor |
| WebLineWidth | Float | 1 | â€” | â€” |
| WebLineWidthInner | Float | -1 | â€” | -1 = mirror WebLineWidth |

## Radial and rings

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| RadialDashed | Boolean | False | â€” | Dashes value arcs using RingDashLength/RingDashSpace; False=solid |
| RingCenterImageSize | Float | 64 | â€” | Center image size in hollow; 0=hide |
| RingDashLength | Float | 4 | â€” | Dash segment length; applies only when RadialDashed=True |
| RingDashSpace | Float | 4 | â€” | Gap between dashes; applies only when RadialDashed=True |
| RingEndLabels | Boolean | False | â€” | Draws name and value stacked top-left in series colors |
| RingGap | Float | 8 | â€” | Space between radial rings |
| RingGradient | Boolean | False | â€” | Fades each value arc from series color to lighter tint along sweep |
| RingLineCap | Int | 1 | 0 / 1 | 0=Butt, 1=Round; dashed arcs always use butt |
| RingWidth | Float | 16 | â€” | Stroke width of each radial ring |

## Candlestick

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| CandleBarSpace | Float | 0.1 | â€” | â€” |
| CandleDecreasingColor | Color | 0 | â€” | 0=red |
| CandleIncreasingColor | Color | 0 | â€” | 0=green |
| CandleIncreasingFill | Boolean | False | â€” | â€” |
| CandleNeutralColor | Color | 0 | â€” | â€” |
| CandleShadowColor | Color | 0 | â€” | 0=same as candle |
| CandleShadowWidth | Float | 1.5 | â€” | â€” |
| ShowCandleBar | Boolean | True | â€” | False draws wicks only |

## Touch, zoom and animation

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| AllowZoom | Boolean | True | â€” | â€” |
| Animate | Boolean | True | â€” | â€” |
| AnimateXYEnabled | Boolean | False | â€” | â€” |
| AnimationDuration | Int | 650 | â€” | â€” |
| AnimationEasing | Int | 5 | 0â€“27 | 5=EaseOutCubic default; 3=EaseInOutQuad; 23=EaseOutBack; 26=EaseOutBounce |
| AutoScaleMinMax | Boolean | False | â€” | Rescales Y to visible window while panning |
| DoubleTapZoom | Boolean | True | â€” | â€” |
| DragDecelerationEnabled | Boolean | True | â€” | Fling momentum after drag; False stops chart immediately |
| DragDecelerationFriction | Float | 0.9 | â€” | â€” |
| DragEnabled | Boolean | True | â€” | â€” |
| DragXEnabled | Boolean | True | â€” | â€” |
| DragYEnabled | Boolean | True | â€” | â€” |
| DrawMarkers | Boolean | True | â€” | â€” |
| HardwareAcceleration | Boolean | True | â€” | â€” |
| HighlightPerDrag | Boolean | True | â€” | â€” |
| Loading | Boolean | False | â€” | â€” |
| LoadingText | String | "" | â€” | â€” |
| MaxHighlightDistance | Float | 500 | â€” | â€” |
| MinOffset | Float | 0 | â€” | â€” |
| PillMarkerEnabled | Boolean | False | â€” | â€” |
| ScaleXEnabled | Boolean | True | â€” | â€” |
| ScaleYEnabled | Boolean | True | â€” | â€” |

## Highlight and selection

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| DashedHighlightLine | Boolean | False | â€” | â€” |
| HighlightDataSetIndex | Int | 0 | â€” | â€” |
| HighlightIndex | Float | -1 | â€” | â€” |
| IgnoreZero | Boolean | False | â€” | When True, entries with value 0 are omitted |

## Limit lines and background layering

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| DrawGridLinesBehindData | Boolean | True | â€” | â€” |
| DrawLimitLinesBehindData | Boolean | True | â€” | â€” |
| LimitLinePosition | Int | 0 | 0 / 1 / 2 / 3 | 0=Left Top, 1=Left Bottom, 2=Right Top, 3=Right Bottom |

`AddLimitLine(Label, Value, Color, LineWidth, Dashed)` adds a threshold line using `LimitLinePosition`. `AddLimitLinePosition(Label, Value, Color, LineWidth, Dashed, Position)` overrides the position for one line. Use `LIMIT_LINE_POS_*` constants rather than numeric values. The default is `LIMIT_LINE_POS_LEFT_TOP`; pass an empty label when the text would collide with data labels. See `axes-and-formatting.md`.

## Designer preview

| Property | Type | Default | Values / range | Description |
|---|---|---:|---|---|
| SampleLabels | String | Jan,Feb,Mar,Apr | â€” | Designer preview data only |
| SampleValues | String | 10,25,18,40 | â€” | Designer preview data only |

## Constants

All numeric values below are handbook encodings. Use named constants in B4A source.

### Chart types
| Constant | Value |
|---|---:|
| CHART_LINE | 0 |
| CHART_COLUMN | 1 |
| CHART_BAR | 2 |
| CHART_PIE | 3 |
| CHART_SCATTER | 4 |
| CHART_BUBBLE | 5 |
| CHART_RADAR | 6 |
| CHART_COMBO | 7 |
| CHART_CANDLE | 8 |
| CHART_POLAR_AREA | 9 |
| CHART_RADIAL | 10 |

### Themes
| Constant | Value |
|---|---:|
| THEME_DEFAULT | 0 |
| THEME_NIGHTFALL | 1 |
| THEME_NIGHTFALL_DARK | 2 |
| THEME_MATERIAL | 3 |
| THEME_PASTEL | 4 |
| THEME_CYBERPUNK | 5 |
| THEME_LIBERTY | 6 |

### Other constants
| Group | Constant | Value |
|---|---|---:|
| Line mode | MODE_LINEAR | 0 |
| Line mode | MODE_STEPPED | 1 |
| Line mode | MODE_CUBIC_BEZIER | 2 |
| Line mode | MODE_HORIZONTAL_BEZIER | 3 |
| Scatter shape | SHAPE_SQUARE | 0 |
| Scatter shape | SHAPE_CIRCLE | 1 |
| Scatter shape | SHAPE_TRIANGLE | 2 |
| Scatter shape | SHAPE_CROSS | 3 |
| Scatter shape | SHAPE_X | 4 |
| Scatter shape | SHAPE_CHEVRON_UP | 5 |
| Scatter shape | SHAPE_CHEVRON_DOWN | 6 |
| Legend | LEGEND_AUTO | 0 |
| Legend | LEGEND_SHOW | 1 |
| Legend | LEGEND_HIDE | 2 |
| Legend position | LEGEND_RIGHT | 0 |
| Legend position | LEGEND_LEFT | 1 |
| Legend position | LEGEND_BOTTOM | 2 |
| Legend position | LEGEND_TOP | 3 |
| Legend form | LEGEND_FORM_DEFAULT | 0 |
| Legend form | LEGEND_FORM_SQUARE | 1 |
| Legend form | LEGEND_FORM_CIRCLE | 2 |
| Legend form | LEGEND_FORM_LINE | 3 |
| Legend orientation | LEGEND_ORIENT_AUTO | 0 |
| Legend orientation | LEGEND_ORIENT_HORIZONTAL | 1 |
| Legend orientation | LEGEND_ORIENT_VERTICAL | 2 |
| Legend direction | LEGEND_DIR_AUTO | 0 |
| Legend direction | LEGEND_DIR_LEFT_TO_RIGHT | 1 |
| Legend direction | LEGEND_DIR_RIGHT_TO_LEFT | 2 |
| Title alignment | TITLE_ALIGN_LEFT | 0 |
| Title alignment | TITLE_ALIGN_CENTER | 1 |
| Title alignment | TITLE_ALIGN_RIGHT | 2 |
| Y title | YTITLE_TOP | 0 |
| Y title | YTITLE_LEFT | 1 |
| Y title | YTITLE_RIGHT | 2 |
| X axis | XAXIS_BOTTOM | 0 |
| X axis | XAXIS_TOP | 1 |
| X axis | XAXIS_BOTH_SIDED | 2 |
| X axis | XAXIS_TOP_INSIDE | 3 |
| X axis | XAXIS_BOTTOM_INSIDE | 4 |
| Y label | YLABEL_OUTSIDE | 0 |
| Y label | YLABEL_INSIDE | 1 |
| Value position | VALUE_POS_INSIDE | 0 |
| Value position | VALUE_POS_OUTSIDE | 1 |
| Value alignment | VALUE_ALIGN_LEFT | 0 |
| Value alignment | VALUE_ALIGN_CENTER | 1 |
| Value alignment | VALUE_ALIGN_RIGHT | 2 |
| Bar corner | BAR_CORNER_ALL | 0 |
| Bar corner | BAR_CORNER_TIP | 1 |
| Ring cap | RING_CAP_BUTT | 0 |
| Ring cap | RING_CAP_ROUND | 1 |

### Animation easing
| Constant | Value |
|---|---:|
| EASING_LINEAR | 0 |
| EASING_EASE_IN_QUAD | 1 |
| EASING_EASE_OUT_QUAD | 2 |
| EASING_EASE_IN_OUT_QUAD | 3 |
| EASING_EASE_IN_CUBIC | 4 |
| EASING_EASE_OUT_CUBIC | 5 |
| EASING_EASE_IN_OUT_CUBIC | 6 |
| EASING_EASE_IN_QUART | 7 |
| EASING_EASE_OUT_QUART | 8 |
| EASING_EASE_IN_OUT_QUART | 9 |
| EASING_EASE_IN_SINE | 10 |
| EASING_EASE_OUT_SINE | 11 |
| EASING_EASE_IN_OUT_SINE | 12 |
| EASING_EASE_IN_EXPO | 13 |
| EASING_EASE_OUT_EXPO | 14 |
| EASING_EASE_IN_OUT_EXPO | 15 |
| EASING_EASE_IN_CIRC | 16 |
| EASING_EASE_OUT_CIRC | 17 |
| EASING_EASE_IN_OUT_CIRC | 18 |
| EASING_EASE_IN_ELASTIC | 19 |
| EASING_EASE_OUT_ELASTIC | 20 |
| EASING_EASE_IN_OUT_ELASTIC | 21 |
| EASING_EASE_IN_BACK | 22 |
| EASING_EASE_OUT_BACK | 23 |
| EASING_EASE_IN_OUT_BACK | 24 |
| EASING_EASE_IN_BOUNCE | 25 |
| EASING_EASE_OUT_BOUNCE | 26 |
| EASING_EASE_IN_OUT_BOUNCE | 27 |

### Gestures
| Constant | Value |
|---|---:|
| GESTURE_NONE | 0 |
| GESTURE_DRAG | 1 |
| GESTURE_X_ZOOM | 2 |
| GESTURE_Y_ZOOM | 3 |
| GESTURE_PINCH_ZOOM | 4 |
| GESTURE_ROTATE | 5 |
| GESTURE_SINGLE_TAP | 6 |
| GESTURE_DOUBLE_TAP | 7 |
| GESTURE_LONG_PRESS | 8 |
| GESTURE_FLING | 9 |

## Events

Declare optional handlers as `Sub Chart_<EventName>` in the Activity. The handbook lists these signatures.

| Event | Parameters |
|---|---|
| ValueSelected | SeriesIndex As Int, EntryIndex As Int, Value As Float |
| ValueSelectedEx | SeriesIndex As Int, EntryIndex As Int, Value As Float, StackIndex As Int, Axis As Int |
| NothingSelected | none |
| ChartClicked | X As Float, Y As Float |
| ChartLongClicked | X As Float, Y As Float |
| ChartDoubleTapped | X As Float, Y As Float |
| ChartScaled | ScaleX As Float, ScaleY As Float |
| ChartTranslated | Dx As Float, Dy As Float |
| ChartFlung | VelocityX As Float, VelocityY As Float |
| GestureStart | Gesture As Int |
| GestureEnd | Gesture As Int |

## Version gates listed in Appendix A

| Feature | Available from | Earlier-version alternative |
|---|---|---|
| CHART_RADIAL, CHART_POLAR_AREA | v10.0 | Not available |
| CHART_COMBO | v10.2 | Draw separate charts |
| SetViewPortOffsets | v10.10 | Use ExtraTopOffset |
| AnimateDataChange | v10.10 | Repopulate with `ClearValues` + `AddValues` (no eased data-change animation) |
| VisibleYRangeMin / VisibleYRangeMax | v10.12 | SetVisibleYRange per render |
| RingEndLabels, RingCenterImage | v10.10 | CenterText only |
| PillShape, StackGap | v10.10 | BarCornerRadius with a large value |
| HighlightIndex (programmatic) | v10.12 | Touch only |

## Important interpretation notes

- `LegendEnabled` is an integer mode, not Boolean: Auto, Show, Hide. Auto hides the legend for one series and for all radial charts.
- `AxisMinimum` and `AxisMaximum` default to broad sentinel values. Leave automatic scaling unless fixed bounds are analytically required.
- `SampleLabels` and `SampleValues` are Designer preview values; they do not populate runtime chart data.
- The handbook's chart type/property values are not permission to pass numeric magic values in code. Prefer named constants.
- The handbook notes `GetNativeChart` as an escape hatch for MPAndroidChart capabilities not wrapped by SithasoMPACharts. Prefer wrapper APIs for normal work; native escape-hatch code needs separate verification and maintenance consideration.
- Data is created and managed exclusively through the DataSet API: `AddDataSet`, `AddLabels`/`AddLabel`, `AddValues`, `AddDataSetStack`, `AddDataSetEntry`, `AddDataSetBubble`, `AddDataSetCandle`, the combo `Add*DataSet` variants and `AddRealtimeValue`. See `dataset-api-cookbook.md`.
