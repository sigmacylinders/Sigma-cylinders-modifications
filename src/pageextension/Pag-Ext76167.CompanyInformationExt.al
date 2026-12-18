pageextension 76167 "Company Information Ext" extends "Company Information"
{
    layout
    {
        addlast(General)
        {
            field("Enable User Sales Loc./Branch"; Rec."Enable User Sales Loc./Branch")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if new sales orders get the Location and Branch from the User Setup of the user creating them, and the default Department.';
            }
            field("Default Sales Department Code"; Rec."Default Sales Department Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shortcut Dimension 3 value that is filled in by default on new sales orders.';
            }
        }
        addafter("Social Media Logo")
        {
            field(HonorLogo; Rec.HonorLogo)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the HonoeLogo field.', Comment = '%';
            }
        }
    }
}
