namespace DefaultPublisher.ALProject1;

controladdin LargeTextBox
{
    RequestedHeight = 300;
    MinimumHeight = 250;
    RequestedWidth = 250;
    MinimumWidth = 100;
    VerticalStretch = true;
    HorizontalStretch = true;
    Scripts = 'LargeTextBox.js';
    StartupScript = 'LargeTextBoxStartup.js';

    event DoubleClicked();
    event ControlReady();
    event TextChanged(NewText: Text);
    procedure SetText(Value: Text);
    procedure SetReadOnly(IsReadOnly: Boolean);
    procedure SetTooltip(TooltipText: Text);
}