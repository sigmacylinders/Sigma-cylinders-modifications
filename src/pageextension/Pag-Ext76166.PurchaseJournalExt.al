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
}
