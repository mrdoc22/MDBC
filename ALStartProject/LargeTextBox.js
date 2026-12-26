var textArea;

function InitControl() {
    if (textArea) return;

    var controlAddIn = document.getElementById('controlAddIn');
    if (!controlAddIn) {
        controlAddIn = document.body;
    }

    textArea = document.createElement('textarea');
    textArea.style.width = '100%';
    textArea.style.height = '100%';
    textArea.style.minHeight = '250px';
    textArea.style.boxSizing = 'border-box';
    textArea.style.fontFamily = '"Segoe UI", sans-serif';
    textArea.style.fontSize = '14px';
    textArea.style.padding = '8px';
    textArea.style.border = '1px solid #ababab';
    textArea.style.resize = 'none';

    textArea.addEventListener('input', function () {
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('TextChanged', [textArea.value]);
    });

    textArea.addEventListener('dblclick', function () {
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('DoubleClicked', []);
    });

    controlAddIn.appendChild(textArea);
    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('ControlReady', []);
}

function SetText(value) {
    InitControl();
    textArea.value = value || '';
}

function SetReadOnly(isReadOnly) {
    InitControl();
    textArea.readOnly = isReadOnly;
    if (isReadOnly) {
        textArea.style.backgroundColor = '#f3f2f1';
        textArea.style.border = 'none';
        textArea.style.cursor = 'pointer';
    }
}

function SetTooltip(tooltipText) {
    InitControl();
    textArea.title = tooltipText || '';
}
