namespace Brevskabeloner;

using System.Globalization;
using System.Utilities;

table 50200 "Brevskabeloner"
{
    Caption = 'Brevskabeloner';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Brevkode"; Code[20])
        {
            Caption = 'Brevkode';
            DataClassification = CustomerContent;
        }
        field(2; "Sprogkode"; Code[10])
        {
            Caption = 'Sprogkode';
            TableRelation = Language;
            DataClassification = CustomerContent;
        }
        field(3; "Brevtekst"; Blob)
        {
            Caption = 'Brevtekst';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Brevkode", "Sprogkode")
        {
            Clustered = true;
        }
    }

    procedure SetBrevtekst(NyTekst: Text)
    var
        OutStr: OutStream;
    begin
        Clear(Rec.Brevtekst);
        Rec.Brevtekst.CreateOutStream(OutStr, TextEncoding::UTF8);
        OutStr.WriteText(NyTekst);
        Rec.Modify();
    end;

    procedure GetBrevtekst(): Text
    var
        InStr: InStream;
        LineText: Text;
        SamletTekst: Text;
    begin
        Rec.CalcFields(Rec.Brevtekst);
        if not Rec.Brevtekst.HasValue() then
            exit('');

        Rec.Brevtekst.CreateInStream(InStr, TextEncoding::UTF8);
        while not InStr.EOS() do begin
            InStr.ReadText(LineText);
            if SamletTekst <> '' then
                SamletTekst += '<br/>' + LineText
            else
                SamletTekst := LineText;
        end;
        exit(SamletTekst);
    end;
}
