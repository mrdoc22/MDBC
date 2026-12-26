namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


pageextension 50101 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            field("Priority Code"; Rec."Priority Code")
            {
                ApplicationArea = All;
                ToolTip = 'Angiver kundens prioriteringsniveau.';
            }

            field("Customer Visits Count"; Rec."Customer Visits Count")
            {
                ApplicationArea = All;
                DrillDownPageId = "Customer Visits";
                ToolTip = 'Viser det samlede antal registrerede kundebesøg. Klik på tallet for at åbne listen.';
            }
        }
    }

    actions
    {
        addlast(Reporting)
        {
            action(PrintCustomerVisits)
            {
                Caption = 'Kundebesøgsoversigt';
                ApplicationArea = All;
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Udskriver en oversigt over registrerede kundebesøg for denne debitor.';

                trigger OnAction()
                var
                    CustVisit: Record "Customer Visit";
                begin
                    CustVisit.SetRange("Customer No.", Rec."No.");
                    Report.Run(Report::"Customer Visits Report", true, false, CustVisit);
                end;
            }
        }
    }
}
