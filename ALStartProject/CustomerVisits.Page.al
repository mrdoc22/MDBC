namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


page 50102 "Customer Visits"
{
    Caption = 'Kundebesøg';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Customer Visit";
    SourceTableView = sorting("Visit Date", "Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Running number';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Number of the Customer';
                }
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

        area(FactBoxes)
        {
            part(NotesFactBox; "Customer Visit Notes Part")
            {
                ApplicationArea = All;
                SubPageLink = "Entry No." = field("Entry No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EditLongNote)
            {
                Caption = 'Rediger note';
                ApplicationArea = All;
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Scope = Repeater;
                ToolTip = 'Åbner et stort tekstfelt til redigering af noten for det valgte besøg.';

                trigger OnAction()
                var
                    CustVisit: Record "Customer Visit";
                begin
                    CustVisit := Rec;
                    CustVisit.SetRecFilter();
                    if Page.RunModal(Page::"Customer Visit Note Dialog", CustVisit) = Action::OK then
                        CurrPage.Update(false);
                end;
            }
        }

        area(Reporting)
        {
            action(PrintVisits)
            {
                Caption = 'Udskriv oversigt';
                ApplicationArea = All;
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                ToolTip = 'Åbner og udskriver en oversigt over de valgte kundebesøg.';

                trigger OnAction()
                var
                    CustVisit: Record "Customer Visit";
                begin
                    //CurrPage.SetSelectionFilter(CustVisit);
                    Report.Run(Report::"Customer Visits Report", true, false, CustVisit);
                end;
            }
        }
    }
}
