tableextension 76128 GenJournalLineExt extends "Gen. Journal Line"
{
    fields
    {
        field(76136; "Foreign Service"; Boolean)
        {
            Caption = 'Foreign Service';
            DataClassification = CustomerContent;
        }
        field(76137; "Description 2"; Text[100])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;
        }
        field(76138; "Cash Client Name"; Text[100])
        {
            Caption = 'Cash Client Name';
            DataClassification = CustomerContent;
        }
    }
}
