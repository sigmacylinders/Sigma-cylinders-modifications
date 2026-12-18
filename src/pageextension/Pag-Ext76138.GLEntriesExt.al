pageextension 76138 GLEntriesExt extends "General Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies an additional description for this entry.';
            }
            field("Foreign Service"; Rec."Foreign Service")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies if this entry is related to a foreign service.';
            }
            field("Cash Client Name"; Rec."Cash Client Name")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the name of the cash client.';
            }
        }
    }
}
