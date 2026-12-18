pageextension 76170 "Posted Sales Invoice SCM Ext" extends "Posted Sales Invoice"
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
