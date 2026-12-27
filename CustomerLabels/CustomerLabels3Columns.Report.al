Namespace Kundelabels;

using Microsoft.Foundation.Address;
using System.Globalization;
using Microsoft.Sales.Customer;
using System.Utilities;

report 50301 "Customer Labels 3 Columns"
{
    Caption = 'Kundeetiketter (3 kolonner)';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    //DefaultLayout = RDLC;
    DefaultLayout = Word;
    //RDLCLayout = './CustomerLabels3Columns.rdlc';
    WordLayout = './CustomerLabels3Columns.docx';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = sorting(Name);
            RequestFilterFields = "No.", Name, "Post Code", "Country/Region Code";

            trigger OnPreDataItem()
            begin
                RowCount := 0;
                ColIndex := 0;
                Clear(AddrLines);
            end;

            trigger OnAfterGetRecord()
            var
                LanguageMgt: Codeunit Language;
            begin
                CurrReport.Language := LanguageMgt.GetLanguageIdOrDefault(Customer."Language Code");

                ColIndex += 1;
                if ColIndex = 1 then
                    RowCount += 1;

                FormatAddress.Customer(TempAddr, Customer);
                AddrLines[RowCount, ColIndex] :=
                    JoinAddressLines(TempAddr);

                if ColIndex = 3 then
                    ColIndex := 0;
            end;
        }

        dataitem(LabelRow; Integer)
        {
            DataItemTableView = sorting(Number);

            column(Col1_Text; AddrLines[Number, 1]) { }
            column(Col2_Text; AddrLines[Number, 2]) { }
            column(Col3_Text; AddrLines[Number, 3]) { }

            trigger OnPreDataItem()
            begin
                if RowCount = 0 then
                    CurrReport.Break();
                SetRange(Number, 1, RowCount);
            end;
        }
    }

    var
        FormatAddress: Codeunit "Format Address";
        TempAddr: array[8] of Text[100];
        AddrLines: array[5000, 3] of Text;
        RowCount: Integer;
        ColIndex: Integer;

    local procedure JoinAddressLines(AddrArray: array[8] of Text[100]): Text
    var
        i: Integer;
        ResultTxt: Text;
        NewLine: Text[2];
    begin
        NewLine[1] := 13;
        NewLine[2] := 10;

        for i := 1 to ArrayLen(AddrArray) do
            if AddrArray[i] <> '' then begin
                if ResultTxt <> '' then
                    ResultTxt += NewLine;
                ResultTxt += AddrArray[i];
            end;
        exit(ResultTxt);
    end;
}
