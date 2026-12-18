pageextension 76168 "Sales Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(General)
        {
            field("Cash Client Number"; Rec."Cash Client Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the customer number used for cash clients.';
            }
        }
    }
}
