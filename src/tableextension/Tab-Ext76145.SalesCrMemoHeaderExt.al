tableextension 76145 "Sales Cr.Memo Header Ext" extends "Sales Cr.Memo Header"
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
