
namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


pageextension 50103 "Customer Card Action Ext" extends "Customer Card"
{
    actions
    {
        addlast(Processing)
        {
            action(LogVisit)
            {
                Caption = 'Registrer besøg';
                ApplicationArea = All;
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Opretter et nyt kundebesøg med dags dato.';

                trigger OnAction()
                var
                    CustVisit: Record "Customer Visit";
                begin
                    CustVisit.Init();
                    CustVisit."Customer No." := Rec."No.";
                    CustVisit."Visit Date" := WorkDate();
                    CustVisit.Notes := 'Registreret fra kundekort';
                    CustVisit.Insert(true);

                    Message('Kundebesøg er oprettet for %1.', Rec.Name);
                end;
            }
        }
    }
}
