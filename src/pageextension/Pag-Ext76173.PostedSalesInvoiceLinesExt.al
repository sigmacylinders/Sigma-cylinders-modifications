pageextension 76173 "Posted Sales Invoice Lines Ext" extends "Posted Sales Invoice Lines"
{
    layout
    {
        addafter(Description)
        {
            field("Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the location from which the items were shipped.';
            }
            field(No2; Rec.No2)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the No2 field.', Comment = '%';
            }

            field("Customer Posting Group"; Rec."Customer Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the customer posting group of the posted sales invoice that this line belongs to.';
            }

        }
        addafter(Quantity)
        {
            field("Currency Code"; Rec."Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the currency code of the posted sales invoice that this line belongs to. Blank means local currency.';
            }
            field("Currency Factor"; Rec."Currency Factor")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the currency factor of the posted sales invoice that this line belongs to.';
            }
        }
    }
}
