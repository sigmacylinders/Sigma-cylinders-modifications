pageextension 76172 "Posted Sales Invoices Ext" extends "Posted Sales Invoices"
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
            field("Currency Factor"; Rec."Currency Factor")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Currency Factor field.', Comment = '%';
            }
        }
    }
}
