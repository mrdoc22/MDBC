namespace DefaultCompany;

using Microsoft.Foundation.Company;
using System.Globalization;
using System.Utilities;

report 50400 "RykkereBrev"
{
    Caption = 'Rykker efter valgt type';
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

            column(Selectedpage; Selectedpagevar)
            {
            }

            column(ValgtSprogKode; ValgtSprogKodevar)
            {
            }
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field(Selectedpage; Selectedpagevar)
                {
                    Caption = 'Selectedpage';
                    ToolTip = 'Type af rykker til at udskrive';
                }

                field(ValgtSprogKode; ValgtSprogKodevar)
                {
                    Caption = 'Language';
                    ToolTip = 'Valgt sprog for rykker';
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = 'Rykkerereport.rdl';
            Caption = 'Standard RDLC-layout';
        }
    }

    trigger OnPreReport()
    var
        LanguageMgt: Codeunit Language;
        Sprogkodevalgt: code[10];
    begin
        case ValgtSprogKodevar of
            ValgtSprogKodevar::Danish:
                Sprogkodevalgt := 'DAN';
            ValgtSprogKodevar::English:
                Sprogkodevalgt := 'ENU';
            else
                Sprogkodevalgt := '';
        end;

        if Sprogkodevalgt <> '' then
            CurrReport.Language := LanguageMgt.GetLanguageIdOrDefault(Sprogkodevalgt);
    end;

    var
        CompanyInfo: Record "Company Information";
        Selectedpagevar: Enum RykkereTypes;
        ValgtSprogKodevar: Enum SprogValg;

}

