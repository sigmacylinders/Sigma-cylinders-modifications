pageextension 76186 "Sales Return Ord Sub No2 Ext" extends "Sales Return Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the alternate item number (Item."No. 2") for this line.';
            }
            field("Engineering Code"; Rec."Engineering Code")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Shows the Engineering Code (Item."Engineering Code") for this line.';
            }
        }
    }
}
