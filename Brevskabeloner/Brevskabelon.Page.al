namespace Brevskabeloner;

using System.Globalization;
using System.Utilities;

page 50200 "Brevskabelon"
{
    Caption = 'Brevskabelon';
    PageType = Document;
    SourceTable = "Brevskabeloner";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Generelt';

                field("Brevkode"; Rec.Brevkode)
                {
                    ApplicationArea = All;
                    Editable = FieldsEditable;
                    ToolTip = 'Angiver koden på brevskabelonen.';
                }
                field("Sprogkode"; Rec.Sprogkode)
                {
                    ApplicationArea = All;
                    Editable = FieldsEditable;
                    ToolTip = 'Angiver sprogkoden (f.eks. DAN) på brevskabelonen.';

                    trigger OnValidate()
                    begin
                        LookupLanguage(Rec.Sprogkode);
                    end;
                }
                field(RedigerbarTekst; RedigerbarTekst)
                {
                    ApplicationArea = All;
                    Caption = 'Brevtekst';
                    Editable = FieldsEditable;
                    MultiLine = true;
                    ToolTip = 'Angiver HTML- eller brødteksten til brevskabelonen.';

                    trigger OnValidate()
                    begin
                        if not FieldsEditable then
                            exit;
                        Rec.SetBrevtekst(RedigerbarTekst);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Newbrev)
            {
                Caption = 'Ny brevskabelon';
                ApplicationArea = All;
                Image = NewDocument;
                ToolTip = 'Opretter en ny brevskabelon.';

                trigger OnAction()
                begin
                    Rec.Init();
                    Clear(EditRec);
                    IsCreateMode := true;
                    FieldsEditable := true;
                    Clear(RedigerbarTekst);
                    UpdatePageCaption();
                    CurrPage.Update(false);
                end;
            }
            action(Editbrev)
            {
                Caption = 'Redigér';
                ApplicationArea = All;
                Image = Edit;
                ToolTip = 'Skifter brevskabelonen til redigeringstilstand.';

                trigger OnAction()
                begin
                    EditRec := Rec;
                    IsCreateMode := false;
                    FieldsEditable := true;
                    UpdatePageCaption();
                    CurrPage.Update(false);
                end;
            }
            action(Viewbrev)
            {
                Caption = 'Vis';
                ApplicationArea = All;
                Image = View;
                ToolTip = 'Skifter brevskabelonen til skrivebeskyttet visning.';

                trigger OnAction()
                begin
                    Clear(EditRec);
                    IsCreateMode := false;
                    FieldsEditable := false;
                    UpdatePageCaption();
                    CurrPage.Update(false);
                end;
            }
            action(SletBrevskabelon)
            {
                Caption = 'Slet brev';
                ApplicationArea = All;
                Image = Delete;
                ToolTip = 'Sletter den valgte brevskabelon efter bekræftelse.';

                trigger OnAction()
                var
                    ConfirmDeleteLbl: Label 'Vil du slette brevskabelonen %1 (%2)?', Comment = '%1 = Brevkode, %2 = Sprogkode';
                begin
                    if (Rec.Brevkode = '') and (Rec.Sprogkode = '') then
                        exit;

                    if not Confirm(ConfirmDeleteLbl, false, Rec.Brevkode, Rec.Sprogkode) then
                        exit;

                    BrevskabelonRec := Rec;
                    if BrevskabelonRec.Get(Rec.Brevkode, Rec.Sprogkode) then
                        BrevskabelonRec.Delete(true);

                    Clear(EditRec);
                    Clear(RedigerbarTekst);
                    IsCreateMode := false;
                    FieldsEditable := false;
                    if Rec.Next() = 0 then
                        if Rec.FindFirst() then;
                    UpdatePageCaption();
                    CurrPage.Update(false);
                end;
            }
            action(IndsaetEksempel)
            {
                Caption = 'Indsæt HTML-skabelon';
                ApplicationArea = All;
                Image = Add;
                ToolTip = 'Indsætter en standard HTML-brevskabelon.';

                trigger OnAction()
                var
                    MustEditErr: Label 'Du skal være i redigeringstilstand (Edit) for at indsætte en HTML-skabelon.';
                    ConfirmOverwriteLbl: Label 'Vil du overskrive den nuværende tekst med en standardskabelon?';
                    DefaultHtmlTxt: Label 'Kære <b>%1</b>,<br/><br/>Tak for din henvendelse vedrørende <i>%2</i>.<br/><br/>Med venlig hilsen<br/><b>%3</b>', Comment = '%1 = Modtager, %2 = Emne, %3 = Afsender';
                begin
                    if not FieldsEditable then
                        Error(MustEditErr);

                    if RedigerbarTekst <> '' then
                        if not Confirm(ConfirmOverwriteLbl, false) then
                            exit;

                    RedigerbarTekst := StrSubstNo(DefaultHtmlTxt, 'Kunde', 'din henvendelse', CompanyName());
                    Rec.SetBrevtekst(RedigerbarTekst);
                    CurrPage.Update(false);
                end;
            }
            action(ForhaandsvisBrev)
            {
                Caption = 'Forhåndsvis brev (PDF)';
                ApplicationArea = All;
                Image = PrintReport;
                ToolTip = 'Gem evt. seneste rettelser før forhåndsvisning og download PDF.';

                trigger OnAction()
                var
                    TempBlob: Codeunit "Temp Blob";
                    OutStr: OutStream;
                    InStr: InStream;
                    FileName: Text;
                    FilenamepdfLbl: Label 'Brevskabelon_%1_%2.pdf', Comment = '%1 = Brevkode, %2 = Sprogkode';
                begin
                    if IsCreateMode and (EditRec.Brevkode <> '') and (EditRec.Sprogkode <> '') then begin
                        Rec := EditRec;
                        Rec.Init();
                        Rec.SetBrevtekst(RedigerbarTekst);
                        Rec.Insert(true);
                        EditRec := Rec;
                        IsCreateMode := false;
                    end else
                        if FieldsEditable and (EditRec.Brevkode <> '') and (EditRec.Sprogkode <> '') then begin
                            Rec.Get(EditRec.Brevkode, EditRec.Sprogkode);
                            Rec.TransferFields(EditRec, false);
                            Rec.SetBrevtekst(RedigerbarTekst);
                            Rec.Modify(true);
                            EditRec := Rec;
                        end;

                    BrevskabelonRec := Rec;
                    BrevskabelonRec.SetRecFilter();
                    TempBlob.CreateOutStream(OutStr);
                    Report.SaveAs(Report::"Test Brevskabeloner", '', ReportFormat::Pdf, OutStr, BrevskabelonRec);

                    TempBlob.CreateInStream(InStr);
                    FileName := StrSubstNo(
                        FilenamepdfLbl,
                        SanitizeFileNamePart(Rec.Brevkode),
                        SanitizeFileNamePart(Rec.Sprogkode));
                    DownloadFromStream(InStr, 'Download PDF', '', 'PDF-filer (*.pdf)|*.pdf', FileName);
                end;
            }
        }
    }

    var
        BrevskabelonRec: Record "Brevskabeloner";
        EditRec: Record "Brevskabeloner";
        LanguageRec: Record Language;
        Brevskabelonpage: Page "Brevskabelon";
        RedigerbarTekst: Text;
        PageCaptionText: Text;
        FieldsEditable: Boolean;
        IsCreateMode: Boolean;
        SkipClose: Boolean;

    trigger OnOpenPage()
    begin
        Clear(EditRec);
        IsCreateMode := false;
        FieldsEditable := false;
        UpdatePageCaption();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        LangID: Integer;
    begin
        RedigerbarTekst := '';
        LangID := GlobalLanguage();

        // Slår sprogkoden (f.eks. 'DAN') op i Language-tabellen (Tabel 8)
        LanguageRec.Reset();
        LanguageRec.SetRange("Windows Language ID", LangID);
        if LanguageRec.FindFirst() then
            EditRec.Sprogkode := LanguageRec.Code;

        EditRec.Brevkode := '';
    end;

    trigger OnAfterGetRecord()
    begin
        RedigerbarTekst := Rec.GetBrevtekst();
        if not IsCreateMode then begin
            Clear(EditRec);
            FieldsEditable := false;
        end;
        UpdatePageCaption();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePageCaption();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if (Rec.Brevkode = '') or (Rec.Sprogkode = '') then
            exit(false);

        Rec.Insert(true);
        if RedigerbarTekst <> '' then
            Rec.SetBrevtekst(RedigerbarTekst);
        EditRec := Rec;
        IsCreateMode := false;
        FieldsEditable := false;
        UpdatePageCaption();
        exit(true);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Rec.Modify(true);
        if RedigerbarTekst <> '' then
            Rec.SetBrevtekst(RedigerbarTekst);
        EditRec := Rec;
        FieldsEditable := false;
        UpdatePageCaption();
        exit(true);
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ConfirmDeleteLbl: Label 'Vil du slette brevskabelonen %1 (%2)?', Comment = '%1 = Brevkode, %2 = Sprogkode';
    begin
        if not Confirm(ConfirmDeleteLbl, false, Rec.Brevkode, Rec.Sprogkode) then
            exit(false);
        exit(true);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        CloseConfirmLbl: Label 'Close: Alle felter er ikke udfyldt. Vil du fortryde den nye post og lukke?';
    begin
        if SkipClose then begin
            SkipClose := false;
            exit(true);
        end;
        SkipClose := false;

        if (EditRec.Brevkode = '') or (EditRec.Sprogkode = '') then
            if Confirm(CloseConfirmLbl, false) then begin
                if IsCreateMode then begin
                    if not Rec.FindFirst() then begin
                        Rec.Init();
                        Clear(Brevskabelonpage);
                    end;

                    Brevskabelonpage.SetFromNewAction(false, false);
                    Brevskabelonpage.SetTableView(Rec); // Valgfrit: kun hvis du vil videregive filtre/aktuel Rec
                    Brevskabelonpage.Update(false);
                    Brevskabelonpage.Run();
                    CurrPage.Close();
                end;
                exit(true);
            end else
                exit(false); // Bliver på pagen så brugeren kan udfylde resten

        if IsCreateMode then begin
            Rec := EditRec;
            Rec.Init();
            Rec.SetBrevtekst(RedigerbarTekst);
            Rec.Insert(true);
            EditRec := Rec; // Vigtigt: opdatér tidsstempel i EditRec efter INSERT
            if not Rec.FindFirst() then begin
                Rec.Init();
                Clear(Brevskabelonpage);
            end;
        end else begin
            Rec.Get(EditRec.Brevkode, EditRec.Sprogkode); // Genindlæs frisk version fra databasen
            Rec.TransferFields(EditRec, false);           // Kopiér alle ikke-nøglefelter over i den friske Rec
            Rec.SetBrevtekst(RedigerbarTekst);
            Rec.Modify(true);
            EditRec := Rec;                               // Opdatér tidsstempel i EditRec efter MODIFY
        end;

        if IsCreateMode or (FieldsEditable and (not IsCreateMode)) then begin
            IsCreateMode := false;
            Brevskabelonpage.SetFromNewAction(false, false);
            Brevskabelonpage.SetTableView(Rec); // Valgfrit: kun hvis du vil videregive filtre/aktuel Rec
            Brevskabelonpage.SetRecord(Rec); // Stiller pagen direkte på denne post
            Brevskabelonpage.Update(false);
            Brevskabelonpage.Run();
        end;

        exit(true);
    end;

    local procedure LookupLanguage(LanguageCode: Code[10])
    begin
        if LanguageCode = '' then
            exit;
        if LanguageRec.Get(LanguageCode) then;
    end;

    local procedure UpdatePageCaption()
    var
        CaptionLbl: Label '%1 - %2', Comment = '%1 = Brevkode, %2 = Sprogkode';
    begin
        if (Rec.Brevkode <> '') or (Rec.Sprogkode <> '') then
            PageCaptionText := StrSubstNo(CaptionLbl, Rec.Brevkode, Rec.Sprogkode)
        else
            PageCaptionText := 'Brevskabelon';
        CurrPage.Caption := PageCaptionText;
    end;

    local procedure SanitizeFileNamePart(InputText: Text): Text
    var
        Cleaned: Text;
    begin
        Cleaned := ConvertStr(InputText, '\/:*?"<>|', '_________');
        Cleaned := DelChr(Cleaned, '=', '_');
        exit(Cleaned);
    end;

    procedure SetFromNewAction(NewIsCreateMode: Boolean; NewFieldsEditable: Boolean)
    begin
        IsCreateMode := NewIsCreateMode;
        FieldsEditable := NewFieldsEditable;
    end;
}
