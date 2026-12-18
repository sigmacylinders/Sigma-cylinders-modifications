tableextension 76118 "Whse. Act. Line Item No2 Ext" extends "Warehouse Activity Line"
{
    fields
    {
        field(76100; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
        }
        field(76101; "Item Engineering Code"; Code[100])
        {
            Caption = 'Item Engineering Code';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Engineering Code" where("No." = field("Item No.")));
        }
    }
}
