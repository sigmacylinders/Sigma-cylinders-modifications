tableextension 76113 "purchase receipt lines ex" extends "Purch. Rcpt. Line"
{
    fields
    {
        // Add changes to table fields here
        field(76100; "Buy-from Vendor Name"; Text[100])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Buy-from Vendor Name" where("No." = field("Order No.")));
        }
        field(76101; "Vendor Invoice No."; Code[35])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Vendor Invoice No." where("No." = field("Order No.")));
        }
        field(76102; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item."No. 2" where("No." = field("No.")));
        }
        field(76103; "Item Engineering Code"; Code[100])
        {
            Caption = 'Item Engineering Code';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Engineering Code" where("No." = field("No.")));
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}