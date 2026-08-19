pageextension 76163 "Posted Transfer Receipt Ext" extends "Posted Transfer Receipt"
{
    actions
    {
        addlast(processing)
        {
            action("Reverse Transfer")
            {
                ApplicationArea = Location;
                Caption = 'Reverse Transfer';
                Image = ReverseLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Create a new transfer order that moves the received items back, with the transfer-from and transfer-to locations swapped and the same lines.';

                trigger OnAction()
                var
                    SigmaModifFuncAndSubs: Codeunit "Sigma Modif. Func and Subs";
                begin
                    SigmaModifFuncAndSubs.CreateReverseTransferOrder(Rec);
                end;
            }
        }
    }
}
