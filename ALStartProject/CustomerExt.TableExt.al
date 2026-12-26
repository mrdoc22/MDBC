namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


tableextension 50100 "Customer Ext" extends Customer
{
    fields
    {
        field(50100; "Priority Code"; Option)
        {
            Caption = 'Prioritetskode';
            DataClassification = CustomerContent;
            OptionMembers = " ",Lav,Normal,"Høj";
            OptionCaption = ' ,Lav,Normal,Høj';

            trigger OnValidate()
            begin
                if ("Priority Code" = "Priority Code"::"Høj") and ("Credit Limit (LCY)" = 0) then
                    Message('Husk at angive en kreditgrænse for kunder med høj prioritet.');
            end;
        }

        field(50101; "Customer Visits Count"; Integer)
        {
            Caption = 'Antal kundebesøg';
            FieldClass = FlowField;
            CalcFormula = count("Customer Visit" where("Customer No." = field("No.")));
            Editable = false;
        }
    }
}
