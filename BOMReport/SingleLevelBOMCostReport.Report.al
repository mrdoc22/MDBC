namespace MinVirksomhed.Manufacturing.BOMReport;

using Microsoft.Foundation.Company;
using Microsoft.Inventory.Item;
using Microsoft.Manufacturing.ProductionBOM;
using System.Utilities;

report 50150 "Single Level BOM Cost Report"
{
    Caption = 'Stykliste med kostpris (1 niveau)';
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
            column(ItemFilters; ItemFilterText)
            {
            }

            dataitem(ParentItem; Item)
            {
                DataItemTableView = sorting("Description") where("Production BOM No." = filter(<> ''));
                RequestFilterFields = "No.", "Inventory Posting Group";

                column(ParentItemNo; "No.")
                {
                    IncludeCaption = true;
                }
                column(ParentItemDescription; Description)
                {
                    IncludeCaption = true;
                }
                column(ParentBaseUnitOfMeasure; "Base Unit of Measure")
                {
                }
                column(ParentUnitCost; "Unit Cost")
                {
                    IncludeCaption = true;
                }

                dataitem(BOMLine; "Production BOM Line")
                {
                    DataItemLink = "Production BOM No." = field("Production BOM No.");
                    DataItemTableView = sorting("Production BOM No.", "Version Code", "Line No.") where(Type = const(Item));

                    column(LineNo; "Line No.")
                    {
                    }
                    column(ComponentNo; "No.")
                    {
                        IncludeCaption = true;
                    }
                    column(ComponentDescription; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(QuantityPer; "Quantity per")
                    {
                        IncludeCaption = true;
                    }
                    column(ScrapPct; "Scrap %")
                    {
                        IncludeCaption = true;
                    }
                    column(UnitOfMeasureCode; "Unit of Measure Code")
                    {
                        IncludeCaption = true;
                    }
                    column(ComponentUnitCost; ComponentUnitCost)
                    {
                    }
                    column(LineTotalCost; LineTotalCost)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        // Hent aktiv version eller linjer uden versionskode
                        SetFilter("Version Code", '%1', '');
                    end;

                    trigger OnAfterGetRecord()
                    var
                        EffectiveQty: Decimal;
                    begin
                        if ComponentItem.Get("No.") then
                            ComponentUnitCost := ComponentItem."Unit Cost"
                        else
                            ComponentUnitCost := 0;

                        // Beregn forbrug inkl. spildprocent og omregn til komponentens basisenhed
                        EffectiveQty := "Quantity per" * (1 + ("Scrap %" / 100));
                        // if "Qty. per Unit of Measure" <> 0 then
                        //     EffectiveQty := EffectiveQty * "Qty. per Unit of Measure";
                        LineTotalCost := Round(EffectiveQty * ComponentUnitCost, 0.01);
                    end;
                }
                trigger OnAfterGetRecord()
                begin
                    if CompanyInfo.Get() then
                        CompanyInfo.CalcFields(Picture);

                    ItemFilterText := ParentItem.GetFilters();
                    if ItemFilterText <> '' then
                        ItemFilterText := StrSubstNo(FilterHeaderLbl, ItemFilterText);
                end;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = 'SingleLevelBOMCost.rdl';
            Caption = 'Standard RDLC-layout';
        }
    }

    labels
    {
        ReportTitleLbl = 'Stykliste med kostpris';
        ComponentUnitCostLbl = 'Kostpris (enhed)';
        LineTotalCostLbl = 'Linjekostpris';
        GroupTotalLbl = 'Samlet kostpris for varenr.';
    }

    var
        CompanyInfo: Record "Company Information";
        ComponentItem: Record Item;
        ItemFilterText: Text;
        ComponentUnitCost: Decimal;
        LineTotalCost: Decimal;
        FilterHeaderLbl: Label 'Filter: %1', Comment = '%1 = Active filters on Item';
}
