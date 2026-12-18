pageextension 76169 "Sales Credit Memo Ext" extends "Sales Credit Memo"
{
    layout
    {
        addafter("Sell-to Customer Name")
        {
            field("Cash Client Name"; Rec."Cash Client Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the name of the cash client.';
            }
        }
    }
}
