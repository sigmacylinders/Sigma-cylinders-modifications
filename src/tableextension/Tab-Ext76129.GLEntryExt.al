tableextension 76129 GLEntryExt extends "G/L Entry"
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
