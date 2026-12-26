namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


pageextension 50107 "Customer Card FactBox Ext" extends "Customer Card"
{
    layout
    {
        addfirst(FactBoxes)
        {
            part(CustomerVisitsPart; "Customer Visits FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Customer No." = field("No.");
            }
        }
    }
}
