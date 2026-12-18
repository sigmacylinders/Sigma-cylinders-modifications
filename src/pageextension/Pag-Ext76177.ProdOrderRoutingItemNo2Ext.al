pageextension 76177 "Prod. Order Routing No2 Ext" extends "Prod. Order Routing"
{
    layout
    {
        addafter("Prod. Order No.")
        {
            field("Prod. Item No."; Rec."Prod. Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Shows the item being produced by the production order line that uses this routing.';
            }
            field(ProdItemNo2; ProdItemNo2)
            {
                ApplicationArea = All;
                Caption = 'Prod. Item No. 2';
                Editable = false;
                ToolTip = 'Shows the alternate item number (Item."No. 2") of the item being produced.';
            }
            field(ProdItemEngineeringCode; ProdItemEngineeringCode)
            {
                ApplicationArea = All;
                Caption = 'Prod. Item Engineering Code';
                Editable = false;
                ToolTip = 'Shows the Engineering Code (Item."Engineering Code") of the item being produced.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ProdItemNo2 := Rec.GetProdItemNo2();
        ProdItemEngineeringCode := Rec.GetProdItemEngineeringCode();
    end;

    var
        ProdItemNo2: Code[20];
        ProdItemEngineeringCode: Code[100];
}
