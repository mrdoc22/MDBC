namespace DefaultPublisher.ALProject1;

using Microsoft.Foundation.Company;
using Microsoft.Sales.Customer;
using System.Utilities;


report 50100 "Customer Visits Report"
{
    Caption = 'Kundebesøgsoversigt';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(ReportHeader; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            column(CompanyName; CompanyProperty.DisplayName())
            {
            }
            column(CompanyPicture; CompanyInfo.Picture)
            {
            }
            column(VisitFilters; VisitFilterText)
            {
            }

            column(HeaderCustomer; HeaderCustomerText)
            {
            }

            dataitem(CustomerVisit; "Customer Visit")
            {
                DataItemTableView = sorting("Visit Date", "Entry No.") order(descending);
                RequestFilterFields = "Customer No.", "Visit Date";

                column(EntryNo; "Entry No.")
                {
                    IncludeCaption = true;
                }
                // column(CustomerNo; "Customer No.")
                // {
                //     IncludeCaption = true;
                // }
                // column(CustomerName; CustomerRec.Name)
                // {
                //     IncludeCaption = true;
                // }
                column(VisitDate; Format("Visit Date", 0, '<Day,2>-<Month,2>-<Year4>'))
                {
                }
                column(Notes; Notes)
                {
                    IncludeCaption = true;
                }

                trigger OnAfterGetRecord()
                begin
                    if CompanyInfo.Get() then
                        CompanyInfo.CalcFields(Picture);

                    if not CustomerRec.Get("Customer No.") then
                        Clear(CustomerRec);

                    VisitFilterText := CustomerVisit.GetFilters();
                    if VisitFilterText <> '' then
                        VisitFilterText := StrSubstNo(FilterHeaderLbl, VisitFilterText);

                    HeaderCustomerText := StrSubstNo(HeaderCustomerLbl, "Customer No.", CustomerRec.Name);
                end;
            }
        }
    }


    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = 'CustomerVisits.rdl';
            Caption = 'Standard RDLC-layout';
        }
        layout(WordLayout)
        {
            Type = Word;
            LayoutFile = 'CustomerVisits.docx';
            Caption = 'Standard Word-layout';
        }
    }

    labels
    {
        ReportTitleLbl = 'Kundebesøgsoversigt';
        VisitDateLbl = 'Visit Date';
    }

    var
        CustomerRec: Record Customer;
        CompanyInfo: Record "Company Information";
        VisitFilterText: Text;
        HeaderCustomerText: Text;
        FilterHeaderLbl: Label 'Filter: %1', Comment = '%1 = Active filters on Customer Visit';
        HeaderCustomerLbl: Label '%1: %2', Comment = '%1 = Customer No, %2 = Customername';

}
