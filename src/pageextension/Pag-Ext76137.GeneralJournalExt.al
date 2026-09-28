pageextension 76137 GeneralJournalExt extends "General Journal"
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
            field("Foreign Service"; Rec."Foreign Service")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if this journal line is related to a foreign service.';
            }
        }
    }
}
