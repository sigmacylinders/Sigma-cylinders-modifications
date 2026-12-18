pageextension 76145 "User Setup Ext" extends "User Setup"
{
    layout
    {
        addafter("Service Resp. Ctr. Filter")
        {
            field("Whse. Receipt Source Document"; Rec."Whse. Receipt Source Document")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the default source document type for warehouse receipts for this user.';
            }
            field("Sales Location Code"; Rec."Sales Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the default sales location code for this user.';
            }
            field("Branch Code"; Rec."Branch Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the branch code (Global Dimension 2) for this user.';
            }
        }
    }
}
