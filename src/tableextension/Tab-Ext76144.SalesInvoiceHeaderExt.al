tableextension 76144 "Sales Invoice Header Ext" extends "Sales Invoice Header"
{
    fields
    {
        field(76100; "Cash Client Name"; Text[100])
        {
            Caption = 'Cash Client Name';
            DataClassification = CustomerContent;
        }
    }
}
