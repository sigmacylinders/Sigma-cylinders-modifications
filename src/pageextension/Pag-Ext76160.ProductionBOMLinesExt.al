pageextension 76160 "Production BOM Lines Ext" extends "Production BOM Lines"
{
    layout
    {
        addafter("No.")
        {
            field("Item No. 2"; Rec."Item No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the alternate item number (Item."No. 2") for this production BOM line.';
            }
            field("Item Engineering Code"; Rec."Item Engineering Code")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Shows the Engineering Code (Item."Engineering Code") for this production BOM line.';
            }
        }
        addbefore("Scrap %")
        {
            field("Scrap Tolerance"; Rec."Scrap Tolerance")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the scrap tolerance percentage. It is added to the work center scrap percentage to make up the Scrap % of this line.';
            }
            field("Work Center Scrap %"; Rec."Work Center Scrap %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the work center scrap percentage. It is added to the scrap tolerance to make up the Scrap % of this line.';
            }
            field(Notes; Rec.Notes)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Notes field.', Comment = '%';
            }
        }
        addafter("Variant Code")
        {
            field("Variant Code 2"; Rec."Variant Code 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Variant Code 2 field.', Comment = '%';
            }
        }

        addafter("Unit of Measure Code")
        {
            field("Slit Per sheet"; Rec."Slit Per sheet")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of slits per sheet for this production BOM line.';
            }
        }


        // modify("Scrap %")
        // {
        //     Editable = false;
        // }
    }
}
