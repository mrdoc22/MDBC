namespace DefaultPublisher.ALProject1;

using Microsoft.Finance.GeneralLedger.Posting;
using Microsoft.Sales.Document;
using Microsoft.Sales.Posting;
using Microsoft.Sales.Receivables;

codeunit 50100 "Sales Post Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc(
        var SalesHeader: Record "Sales Header";
        var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        SalesShptHdrNo: Code[20];
        RetRcpHdrNo: Code[20];
        SalesInvHdrNo: Code[20];
        SalesCrMemoHdrNo: Code[20];
        CommitIsSuppressed: Boolean;
        InvtPickPutaway: Boolean;
        var CustLedgerEntry: Record "Cust. Ledger Entry";
        WhseShip: Boolean;
        WhseReceiv: Boolean;
        PreviewMode: Boolean)
    var
        CustVisit: Record "Customer Visit";
    begin
        // Undgå at oprette poster, hvis brugeren blot kører "Vis bogføring" (Preview)
        if PreviewMode then
            exit;

        // Kør kun, hvis der faktisk blev bogført en salgsfaktura (SalesInvHdrNo er udfyldt)
        if SalesInvHdrNo = '' then
            exit;

        CustVisit.Init();
        CustVisit."Customer No." := SalesHeader."Sell-to Customer No.";
        CustVisit."Visit Date" := SalesHeader."Posting Date";
        CustVisit.Notes := CopyStr(StrSubstNo(AutoLogNoteLbl, SalesInvHdrNo), 1, MaxStrLen(CustVisit.Notes));
        CustVisit.Insert(true);
    end;

    var
        AutoLogNoteLbl: Label 'Automatic log: Invoice %1 posted', Comment = '%1 = Sales Invoice No.';
}
