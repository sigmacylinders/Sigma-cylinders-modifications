pageextension 76185 "Posted Sales Cr.Memo Lines Ext" extends "Posted Sales Credit Memo Lines"
{
    layout
    {
        addafter(Description)
        {
            field("Customer Posting Group"; Rec."Customer Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the customer posting group of the posted sales credit memo that this line belongs to.';
            }
        }
        addafter(Quantity)
        {
            field("Currency Code"; Rec."Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the currency code of the posted sales credit memo that this line belongs to. Blank means local currency.';
            }
            field("Currency Factor"; Rec."Currency Factor")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the currency factor of the posted sales credit memo that this line belongs to.';
            }
        }
    }
}
