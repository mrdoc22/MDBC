namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


table 50100 "Customer Visit"
{
    Caption = 'Customer Visit';
    DataClassification = CustomerContent;


    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
        }
        field(3; "Visit Date"; Date)
        {
            Caption = 'Visit Date';
        }
        field(4; Notes; Text[2048])
        {
            Caption = 'Notes';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(VisitDateKey; "Visit Date", "Entry No.")
        {
        }
    }
}
