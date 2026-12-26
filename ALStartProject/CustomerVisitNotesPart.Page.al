namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;

page 50107 "Customer Visit Notes Part"
{
    Caption = 'Besøgsnoter';
    PageType = CardPart;
    ApplicationArea = All;
    SourceTable = "Customer Visit";

    layout
    {
        area(Content)
        {
            usercontrol(NotesViewer; FactBoxTextBox)
            {
                ApplicationArea = All;

                trigger ControlReady()
                begin
                    IsControlReady := true;
                    CurrPage.NotesViewer.SetReadOnly(true);
                    CurrPage.NotesViewer.SetTooltip(EditTooltipLbl);
                    CurrPage.NotesViewer.SetText(Rec.Notes);
                end;

                trigger DoubleClicked()
                var
                    CustVisit: Record "Customer Visit";
                begin
                    if Rec."Entry No." = 0 then
                        exit;

                    CustVisit := Rec;
                    CustVisit.SetRecFilter();
                    if Page.RunModal(Page::"Customer Visit Note Dialog", CustVisit) = Action::OK then begin
                        CurrPage.Update(false);
                        CurrPage.NotesViewer.SetText(Rec.Notes);
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if IsControlReady then
            CurrPage.NotesViewer.SetText(Rec.Notes);
    end;

    var
        IsControlReady: Boolean;
        EditTooltipLbl: Label 'Dobbeltklik på teksten for at redigere besøgsnoten.';
}