pageextension 76166 PurchaseJournalExt extends "Purchase Journal"
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies an additional description for this journal line.';
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            separator("-")
            {
                Caption = '-';
            }
            action(GetStandardJournals)
            {
                ApplicationArea = Suite;
                Caption = '&Get Standard Journals';
                Ellipsis = true;
                Image = GetStandardJournal;
                ToolTip = 'Select a standard general journal to be inserted.';

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    StdGenJnl.FilterGroup := 2;
                    StdGenJnl.SetRange("Journal Template Name", Rec."Journal Template Name");
                    StdGenJnl.FilterGroup := 0;

                    if PAGE.RunModal(PAGE::"Standard General Journals", StdGenJnl) = ACTION::LookupOK then begin
                        if IsSimplePage then
                            // If this page is opend in simple mode then use the current doc no. for every G/L lines that are created
                            // from standard journal.
                            StdGenJnl.CreateGenJnlFromStdJnlWithDocNo(StdGenJnl, CurrentJnlBatchName, Rec."Document No.", Rec."Posting Date")
                        else
                            StdGenJnl.CreateGenJnlFromStdJnl(StdGenJnl, CurrentJnlBatchName);
                        Message(Text000, StdGenJnl.Code);
                    end;

                    CurrPage.Update(true);
                end;
            }
            action(SaveAsStandardJournal)
            {
                ApplicationArea = Suite;
                Caption = '&Save as Standard Journal';
                Ellipsis = true;
                Image = SaveasStandardJournal;
                ToolTip = 'Define the journal lines that you want to use later as a standard journal before you post the journal.';

                trigger OnAction()
                var
                    [SecurityFiltering(SecurityFilter::Filtered)]
                    GenJnlBatch: Record "Gen. Journal Batch";
                    [SecurityFiltering(SecurityFilter::Filtered)]
                    GeneralJnlLines: Record "Gen. Journal Line";
                    StdGenJnl: Record "Standard General Journal";
                    SaveAsStdGenJnl: Report "Save as Standard Gen. Journal";
                begin
                    GeneralJnlLines.SetFilter("Journal Template Name", Rec."Journal Template Name");
                    GeneralJnlLines.SetFilter("Journal Batch Name", CurrentJnlBatchName);
                    CurrPage.SetSelectionFilter(GeneralJnlLines);
                    GeneralJnlLines.CopyFilters(Rec);

                    GenJnlBatch.Get(Rec."Journal Template Name", CurrentJnlBatchName);
                    SaveAsStdGenJnl.Initialise(GeneralJnlLines, GenJnlBatch);
                    SaveAsStdGenJnl.RunModal();
                    if not SaveAsStdGenJnl.GetStdGeneralJournal(StdGenJnl) then
                        exit;

                    Message(Text001, StdGenJnl.Code);
                end;
            }
        }
    }
    var

        Text000: Label 'General Journal lines have been successfully inserted from Standard General Journal %1.';
        Text001: Label 'Standard General Journal %1 has been successfully created.';
}
