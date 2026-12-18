tableextension 76143 "Sales Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(76100; "Cash Client Number"; Code[20])
        {
            Caption = 'Cash Client Number';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
    }
}
