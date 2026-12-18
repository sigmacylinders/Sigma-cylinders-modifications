tableextension 76133 "User Setup Ext" extends "User Setup"
{
    fields
    {
        field(76100; "Whse. Receipt Source Document"; Enum "Warehouse Activity Source Document")
        {
            Caption = 'Whse. Receipt Source Document';
            DataClassification = CustomerContent;
        }
        field(76101; "Sales Location Code"; Code[10])
        {
            Caption = 'Sales Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code where("Use As In-Transit" = const(false));
        }
        field(76102; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));
        }
    }
}
