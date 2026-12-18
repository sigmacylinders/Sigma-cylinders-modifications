tableextension 76142 "Company Information Ext" extends "Company Information"
{
    fields
    {
        field(76100; "Enable User Sales Loc./Branch"; Boolean)
        {
            Caption = 'Enable User Sales Location/Branch';
            DataClassification = CustomerContent;
        }
        field(76101; "Default Sales Department Code"; Code[20])
        {
            Caption = 'Default Sales Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));
        }
        field(76102; HonorLogo; Blob)
        {
            Subtype = Bitmap;
        }
    }
}
