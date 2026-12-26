namespace Brevskabeloner;

using Microsoft.CRM.Contact;
using Microsoft.Foundation.Company;
using Microsoft.Sales.Customer;

report 50200 "Test Brevskabeloner"
{
    Caption = 'Test Brevskabeloner';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/TestBrevskabeloner.rdl';

    dataset
    {
        dataitem(Brevskabeloner; "Brevskabeloner")
        {
            RequestFilterFields = "Brevkode", "Sprogkode";

            column(Reporttekst; Reporttekst)
            {
            }
            column(CompanyName; CompanyInfo.Name)
            {
            }
            column(CustomerNo; CustomerRec."No.")
            {
            }
            column(CustomerName; CustomerRec.Name)
            {
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get();
                if CustomerRec."No." <> '' then
                    CustomerRec.Get(CustomerRec."No.");
            end;

            trigger OnAfterGetRecord()
            begin
                Reporttekst := MergeCustomerIntoText(Brevskabeloner.GetBrevtekst(), CustomerRec);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Kundefletning';

                    field(CustomerNoField; CustomerRec."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Kundenr.';
                        ToolTip = 'Vælg den kunde, der skal flettes ind i brevet.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SelectedCustomer: Record Customer;
                            CustomerListPage: Page "Customer List";
                        begin
                            if CustomerRec."No." <> '' then
                                SelectedCustomer.Get(CustomerRec."No.");
                            CustomerListPage.SetRecord(SelectedCustomer);
                            CustomerListPage.LookupMode(true);
                            if CustomerListPage.RunModal() = Action::LookupOK then begin
                                CustomerListPage.GetRecord(SelectedCustomer);
                                CustomerRec := SelectedCustomer;
                                Text := CustomerRec."No.";
                                exit(true);
                            end;
                            exit(false);
                        end;

                        trigger OnValidate()
                        begin
                            if CustomerRec."No." <> '' then
                                CustomerRec.Get(CustomerRec."No.")
                            else
                                Clear(CustomerRec);
                        end;
                    }
                    field(CustomerNameField; CustomerRec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Kundenavn';
                        Editable = false;
                        ToolTip = 'Viser navnet på den valgte kunde.';
                    }
                }
            }
        }
    }

    var
        CompanyInfo: Record "Company Information";
        CustomerRec: Record Customer;
        Reporttekst: Text;

    local procedure MergeCustomerIntoText(RawText: Text; Cust: Record Customer): Text
    var
        ResultText: Text;
    begin
        ResultText := RawText;
        if Cust."No." = '' then
            exit(ResultText);

        ResultText := ResultText.Replace('{CustomerNo}', Cust."No.");
        ResultText := ResultText.Replace('{CustomerName}', Cust.Name);
        ResultText := ResultText.Replace('{Address}', Cust.Address);
        ResultText := ResultText.Replace('{PostCode}', Cust."Post Code");
        ResultText := ResultText.Replace('{City}', Cust.City);
        ResultText := ResultText.Replace('{LanguageCode}', Cust."Language Code");
        exit(ResultText);
    end;
}
