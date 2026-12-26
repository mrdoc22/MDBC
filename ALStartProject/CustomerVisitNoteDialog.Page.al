namespace DefaultPublisher.ALProject1;


page 50108 "Customer Visit Note Dialog"
{
    Caption = 'Rediger besøgsnote';
    PageType = StandardDialog;
    ApplicationArea = All;
    SourceTable = "Customer Visit";

    layout
    {
        area(Content)
        {
            usercontrol(NotesEditor; LargeTextBox)
            {
                ApplicationArea = All;

                trigger ControlReady()
                begin
                    NoteText := Rec.Notes;
                    CurrPage.NotesEditor.SetReadOnly(false);
                    CurrPage.NotesEditor.SetText(NoteText);
                end;

                trigger TextChanged(NewText: Text)
                begin
                    NoteText := CopyStr(NewText, 1, MaxStrLen(Rec.Notes));
                end;
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::OK then begin
            Rec.Notes := NoteText;
            Rec.Modify(true);
        end;
    end;

    var
        NoteText: Text[2048];
}