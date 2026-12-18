tableextension 76148 "Prod. Order Rtng Line No2 Ext" extends "Prod. Order Routing Line"
{
    fields
    {
        field(76100; "Prod. Item No."; Code[20])
        {
            Caption = 'Prod. Item No.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Prod. Order Line"."Item No." where(Status = field(Status),
                                                                     "Prod. Order No." = field("Prod. Order No."),
                                                                     "Routing Reference No." = field("Routing Reference No."),
                                                                     "Routing No." = field("Routing No.")));
        }
    }

    procedure GetProdItemNo2(): Code[20]
    var
        Item: Record Item;
    begin
        Rec.CalcFields("Prod. Item No.");
        if Rec."Prod. Item No." = '' then
            exit('');
        if Item.Get(Rec."Prod. Item No.") then
            exit(Item."No. 2");
    end;

    procedure GetProdItemEngineeringCode(): Code[100]
    var
        Item: Record Item;
    begin
        Rec.CalcFields("Prod. Item No.");
        if Rec."Prod. Item No." = '' then
            exit('');
        if Item.Get(Rec."Prod. Item No.") then
            exit(Item."Engineering Code");
    end;
}
