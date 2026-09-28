pageextension 76165 PaymentJournalExt extends "Payment Journal"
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
