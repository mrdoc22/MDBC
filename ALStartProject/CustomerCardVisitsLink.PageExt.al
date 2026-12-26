namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


pageextension 50105 "Customer Card Visits Link" extends "Customer Card"
{
    actions
    {
        addlast(Navigation)
        {
            action(ShowCustomerVisits)
            {
                Caption = 'Kundebesøg';
                ApplicationArea = All;
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Category8; // Vises under "Kunde" i handlingslinjen
                RunObject = page "Customer Visits";
                RunPageLink = "Customer No." = field("No.");
                ToolTip = 'Viser alle registrerede kundebesøg for denne debitor.';
            }
        }
    }
}
