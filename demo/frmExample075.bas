B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Activity
Version=11
@EndOfDesignText@

#region Activity Attributes
	#FullScreen: False
	#IncludeTitle: False
#End Region

Sub Process_Globals
End Sub

Sub Globals
	Private Chart As SithasoMPACharts
	Private TitleLabel As Label
	Private BackButton As Button
	Private PreviousButton As Button
	Private NextButton As Button
	Private NoteLabel As Label
End Sub

Sub Activity_Create (FirstTime As Boolean)
	Activity.Color = Colors.White

	TitleLabel.Initialize("")
	TitleLabel.TextSize = 20
	TitleLabel.TextColor = Colors.RGB(27, 38, 59)
	TitleLabel.Gravity = Gravity.CENTER_VERTICAL
	Activity.AddView(TitleLabel, 16dip, 28dip, Activity.Width - 32dip, 48dip)

	BackButton.Initialize("BackButton")
	BackButton.Text = "Examples"
	BackButton.TextSize = 12
	Activity.AddView(BackButton, 8dip, 80dip, 76dip, 42dip)

	PreviousButton.Initialize("PreviousButton")
	PreviousButton.Text = "< Prev"
	PreviousButton.TextSize = 12
	Activity.AddView(PreviousButton, Activity.Width - 166dip, 80dip, 76dip, 42dip)

	NextButton.Initialize("NextButton")
	NextButton.Text = "Next >"
	NextButton.TextSize = 12
	Activity.AddView(NextButton, Activity.Width - 84dip, 80dip, 76dip, 42dip)

	Chart.Initialize("Chart")
	Dim ChartTop As Int = 136dip
	Dim ChartHeight As Int = Min(360dip, Max(220dip, Activity.Height - ChartTop - 150dip))
	Activity.AddView(Chart, 8dip, ChartTop, Activity.Width - 16dip, ChartHeight)

	NoteLabel.Initialize("")
	NoteLabel.TextSize = 13
	NoteLabel.TextColor = Colors.RGB(85, 98, 113)
	NoteLabel.Gravity = Gravity.TOP
	Dim NoteTop As Int = ChartTop + ChartHeight + 26dip
	Dim NoteHeight As Int = Max(40dip, Activity.Height - NoteTop - 20dip)
	Activity.AddView(NoteLabel, 18dip, NoteTop, Activity.Width - 36dip, NoteHeight)
	'
	TitleLabel.Text = "75. Material: Budget"
	NoteLabel.Text = "Material horizontal bar chart: 5 Material category colors, corner radius 11, value labels."
	'
	BuildChart
End Sub

Sub Activity_Resume
End Sub

Sub Activity_Pause (UserClosed As Boolean)
End Sub
'
Private Sub BuildChart
	Chart.BeginUpdate
	Chart.Title = "Material: Budget"
	Chart.ShowTitle = True
	Chart.ChartType = Chart.CHART_BAR
	Chart.XAxisPosition = Chart.XAXIS_BOTTOM
	Chart.FitBars = True
	Chart.LegendEnabled = Chart.LEGEND_AUTO
	Chart.XTitle = "Value"
	Chart.YTitle = "Category"
	Chart.ApplyMaterialTheme
	Chart.TitleBold = True
	Chart.TitleSize = 17
	Chart.SubtitleSize = 13
	Chart.BadgeBackgroundColor = 0xFFE8F5E9
	Chart.BadgeTextColor = 0xFF2E7D32
	Chart.Title = "Material: Budget"
	Chart.ShowTitle = True
	Chart.Subtitle = "Share of monthly spend"
	Chart.ShowSubtitle = True
	Chart.BarWidth = 0.5
	Chart.BarCornerRadius = 11
	Chart.BarGradient = True
	Chart.DrawBarShadow = True
	Chart.DrawValues = True
	Chart.Decimals = 0
	Chart.AxisSuffix = "%"
	Chart.DrawAxisValues = False
	Chart.AxisMinimum = 0
	Chart.AxisMaximum = 80
	Dim ThPal As List = Array As Int(0xFF2ECC71, 0xFF3498DB, 0xFFF1C40F, 0xFFE74C3C, 0xFF9B59B6)
	Chart.Palette = ThPal
	Chart.SetExtraOffsets(4, 4, 4, 4)
'
	Dim DS0 As Int = Chart.AddDataSet("Budget", 0xFF2ECC71)
	Chart.AddValues(DS0, Array As Double(18, 28, 36, 48, 64))
	Chart.SetDataSetColors(DS0, Array As Int(0xFF2ECC71, 0xFF3498DB, 0xFFF1C40F, 0xFFE74C3C, 0xFF9B59B6))
	Chart.AddLabels(Array As String("Other", "Fun", "Travel", "Food", "Rent"))
	Chart.EndUpdate
End Sub

Sub PreviousButton_Click
    StartActivity(frmExample074)
End Sub

Sub NextButton_Click
    StartActivity(frmExample076)
End Sub

Sub BackButton_Click
	' B4A's StartActivity adds FLAG_ACTIVITY_REORDER_TO_FRONT and the main
	' activity is singleTop, so this brings the existing ListView to the
	' front from any page instead of creating a second one.
	StartActivity(Main)
End Sub
