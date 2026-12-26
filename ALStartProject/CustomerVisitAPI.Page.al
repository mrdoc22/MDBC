namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


page 50104 "Customer Visit API"
{
    PageType = API;
    Caption = 'Customer Visit API';
    APIPublisher = 'minvirksomhed';
    APIGroup = 'crm';
    APIVersion = 'v1.0';
    EntityName = 'customerVisit';
    EntitySetName = 'customerVisits';
    SourceTable = "Customer Visit";
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                }
                field(customerNo; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                }
                field(visitDate; Rec."Visit Date")
                {
                    Caption = 'Visit Date';
                }
                field(notes; Rec.Notes)
                {
                    Caption = 'Notes';
                }
            }
        }
    }
}
