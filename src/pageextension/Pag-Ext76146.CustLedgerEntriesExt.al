pageextension 76146 "Cust. Ledger Entries Ext." extends "Customer Ledger Entries"
{
    layout
    {
        addafter("Customer Name")
        {
            field("Cash Client Name"; Rec."Cash Client Name")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the name of the cash client.';
            }
        }
    }

    actions
    {
        addlast(reporting)
        {
            action("Sales Customer Ledger Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Customer Ledger Entries';
                Image = Report;
                ToolTip = 'Run the Sales Customer Ledger Entries report.';

                trigger OnAction()
                var
                    SalesCustLedgReport: Report "Sales Customer Ledger Entries";
                begin
                    SalesCustLedgReport.SetTableView(Rec);
                    SalesCustLedgReport.Run();
                end;
            }
        }
    }
}
