pageextension 76174 "Posted Sales Shpt Sub No2 Ext" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("Item No. 2"; Rec."Item No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the alternate item number (Item."No. 2") for this posted shipment line.';
            }
            field("Item Engineering Code"; Rec."Item Engineering Code")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Shows the Engineering Code (Item."Engineering Code") for this posted shipment line.';
            }
        }
    }
}
