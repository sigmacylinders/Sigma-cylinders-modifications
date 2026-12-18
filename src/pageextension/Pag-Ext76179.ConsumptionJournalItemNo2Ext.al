pageextension 76179 "Consumption Journal No2 Ext" extends "Consumption Journal"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; Rec."Item No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the alternate item number (Item."No. 2") for this journal line.';
            }
            field("Item Engineering Code"; Rec."Item Engineering Code")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Shows the Engineering Code (Item."Engineering Code") for this journal line.';
            }
        }
    }
}
