tableextension 76146 "Cust. Ledger Entry Ext" extends "Cust. Ledger Entry"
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
