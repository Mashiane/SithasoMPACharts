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
	TitleLabel.Text = "18. Value alignment"
	NoteLabel.Text = "Same stacked bars, but ValueAlign = VALUE_ALIGN_LEFT parks each value at the segment start. CENTER is the default; VALUE_ALIGN_RIGHT mirrors it."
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
	Chart.Title = "Value alignment"
	Chart.ShowTitle = True
	Chart.ChartType = Chart.CHART_BAR
	Chart.XAxisPosition = Chart.XAXIS_BOTTOM
	Chart.FitBars = True
	Chart.LegendEnabled = Chart.LEGEND_AUTO
	Chart.XTitle = "Value"
	Chart.YTitle = "Category"
	Chart.Stacked = True
	Chart.StackLabels = Array("Direct", "Organic", "Social")
	Chart.BarCornerRadius = 6
	Chart.BarWidth = 0.55
	Chart.DrawValues = True
	Chart.DrawWholeStack = True
	Chart.DrawValueAboveBar = False
	Chart.ValueFontSize = 9
	Chart.ValueTextColor = Colors.White
	Chart.ValueAlign = Chart.VALUE_ALIGN_LEFT
	Chart.LegendEnabled = Chart.LEGEND_SHOW
	Chart.LegendPosition = Chart.LEGEND_TOP
'
	Dim DS0 As Int = Chart.AddDataSet("Traffic", 0)
	Chart.AddDataSetStack(DS0, Array As Double(35, 25, 15))
	Chart.AddDataSetStack(DS0, Array As Double(28, 32, 20))
	Chart.AddDataSetStack(DS0, Array As Double(40, 22, 18))
	Chart.AddDataSetStack(DS0, Array As Double(30, 26, 24))
	Chart.AddLabels(Array As String("Desktop", "Mobile", "Tablet", "Console"))
	Chart.EndUpdate
End Sub

Sub PreviousButton_Click
    StartActivity(frmExample017)
End Sub

Sub NextButton_Click
    StartActivity(frmExample019)
End Sub

Sub BackButton_Click
	' B4A's StartActivity adds FLAG_ACTIVITY_REORDER_TO_FRONT and the main
	' activity is singleTop, so this brings the existing ListView to the
	' front from any page instead of creating a second one.
	StartActivity(Main)
End Sub
