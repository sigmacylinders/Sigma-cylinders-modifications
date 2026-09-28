tableextension 76130 PostedGenJournalLineExt extends "Posted Gen. Journal Line"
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
    }
}
