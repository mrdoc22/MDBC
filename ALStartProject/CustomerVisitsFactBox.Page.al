namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


page 50106 "Customer Visits FactBox"
{
    Caption = 'Kundebesøg';
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Customer Visit";
    SourceTableView = sorting("Visit Date", "Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Visit Date"; Rec."Visit Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Date of the visit';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Notes about the visit';
                }
            }
        }
    }
}
