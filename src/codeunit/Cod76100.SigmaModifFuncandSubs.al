codeunit 76100 "Sigma Modif. Func and Subs"
{
    Permissions = tabledata "Item Ledger Entry" = m;

    trigger OnRun()
    begin

    end;

    //transdfers attachments
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", 'OnAfterGetRefTable', '', false, false)]
    local procedure OnAfterGetRefTable(var RecRef: RecordRef; DocumentAttachment: Record "Document Attachment")
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";

    begin
        case DocumentAttachment."Table ID" of


            Database::"Warehouse Shipment Header":
                begin
                    RecRef.Open(Database::"Warehouse Shipment Header");
                    if WarehouseShipmentHeader.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(WarehouseShipmentHeader);
                end;
            Database::"Warehouse Receipt Header":
                begin
                    RecRef.Open(Database::"Warehouse Receipt Header");
                    if WarehouseReceiptHeader.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(WarehouseReceiptHeader);
                end;
        end;
    end;

    //OnAfterGetRecRefFail (Page Event)
    [EventSubscriber(ObjectType::Page, Page::"Doc. Attachment List Factbox", 'OnAfterGetRecRefFail', '', false, false)]
    local procedure DocAttachmentListFactbox_OnAfterGetRecRefFail(var Sender: Page "Doc. Attachment List Factbox"; DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        case DocumentAttachment."Table ID" of
            DATABASE::"Warehouse Shipment Header":
                begin
                    RecRef.Open(DATABASE::"Warehouse Shipment Header");
                    if WarehouseShipmentHeader.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(WarehouseShipmentHeader);
                end;

            Database::"Warehouse Receipt Header":
                begin
                    RecRef.Open(Database::"Warehouse Receipt Header");
                    if WarehouseReceiptHeader.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(WarehouseReceiptHeader);
                end;
        end;
    end;
    //OnAfterInitFieldsFromRecRef (Table Event)
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnAfterInitFieldsFromRecRef', '', false, false)]
    local procedure DocumentAttachment_OnAfterInitFieldsFromRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        RecNo: Code[20];
    begin
        case RecRef.Number of
            Database::"Warehouse Shipment Header", Database::"Warehouse Receipt Header":
                begin
                    FieldRef := RecRef.Field(1); // Assuming Entry No. is the first field
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                end;

        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", 'OnAfterTableHasNumberFieldPrimaryKey', '', false, false)]
    local procedure OnAfterTableHasNumberFieldPrimaryKey(TableNo: Integer; var Result: Boolean; var FieldNo: Integer)
    begin
        case TableNo of
            Database::"Warehouse Shipment Header", Database::"Warehouse Receipt Header":
                begin
                    FieldNo := 1;
                    Result := true;
                end;
        end;
    end;
    //send field to posted transfers
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforeInsertTransShptHeader', '', false, false)]
    local procedure OnBeforeInsertTransShptHeader(var TransShptHeader: Record "Transfer Shipment Header"; TransHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean)
    begin
        TransShptHeader."Parent Transfer Order #" := TransHeader."Parent Transfer Order #";
        TransShptHeader."Production Order No." := TransHeader."Production Order No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeInsertTransRcptHeader, '', false, false)]
    local procedure OnBeforeInsertTransRcptHeader(var TransRcptHeader: Record "Transfer Receipt Header"; TransHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var Handled: Boolean)
    begin
        TransRcptHeader."Parent Transfer Order #" := TransHeader."Parent Transfer Order #";
        TransRcptHeader."Production Order No." := TransHeader."Production Order No.";
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnAfterInsertTransShptLine', '', false, false)]
    local procedure OnAfterInsertTransShptLine(var TransShptLine: Record "Transfer Shipment Line"; TransLine: Record "Transfer Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; TransShptHeader: Record "Transfer Shipment Header")
    begin
        TransShptLine."Parent Transfer Order #" := TransLine."Parent Transfer Order #";
        TransShptLine."Parent Transfer Order line #" := TransLine."Parent Transfer Order line #";
        TransShptLine."Prod. Order No." := TransLine."Prod. Order No.";
        TransShptLine."Prod. Order Line No." := TransLine."Prod. Order Line No.";
        TransShptLine."Prod. Order Component Line No." := TransLine."Prod. Order Component Line No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnAfterInsertTransRcptLine, '', false, false)]
    local procedure OnAfterInsertTransRcptLine(var TransRcptLine: Record "Transfer Receipt Line"; TransLine: Record "Transfer Line"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; TransferReceiptHeader: Record "Transfer Receipt Header")
    begin
        TransRcptLine."Parent Transfer Order #" := TransLine."Parent Transfer Order #";
        TransRcptLine."Parent Transfer Order line #" := TransLine."Parent Transfer Order line #";
        TransRcptLine."Prod. Order No." := TransLine."Prod. Order No.";
        TransRcptLine."Prod. Order Line No." := TransLine."Prod. Order Line No.";
        TransRcptLine."Prod. Order Component Line No." := TransLine."Prod. Order Component Line No.";
    end;



    //create PTO
    procedure CreateParentTransferorder(var ReleasedProductionOrder: Record "Production Order")
    var

        ParentTransferOrder: Record "Parent Transfer order";
        ParentTransferorderLines: Record "Parent Transfer Order Line";
        ProductionOrderComponents: Record "Prod. Order Component";
        LineNo: Integer;
    begin
        ReleasedProductionOrder.TestField("To Location");
        LineNo := 10000;
        ParentTransferOrder.Init();
        ParentTransferOrder.Insert(true);
        Clear(ProductionOrderComponents);
        ProductionOrderComponents.SetRange(Status, ProductionOrderComponents.Status::Released);
        ProductionOrderComponents.SetRange("Prod. Order No.", ReleasedProductionOrder."No.");
        ProductionOrderComponents.SetFilter("Transfer From Location", '<> %1', '');
        ProductionOrderComponents.SetRange(Processed, false);
        if ProductionOrderComponents.FindSet() then
            repeat
                Clear(ParentTransferorderLines);
                ParentTransferorderLines."Parent Transfer Order #" := ParentTransferOrder."Parent Transfer Order #";
                ParentTransferorderLines."Line No." := LineNo;
                LineNo := LineNo + 10000;
                ParentTransferorderLines."Production order Description" := ReleasedProductionOrder.Description;
                ParentTransferorderLines.Select := false;
                ParentTransferorderLines."Prod. Order No." := ReleasedProductionOrder."No.";
                ParentTransferorderLines."Prod. Order Line No." := ProductionOrderComponents."Prod. Order Line No.";
                ParentTransferorderLines."Prod. Order Component Line No." := ProductionOrderComponents."Line No.";
                ParentTransferorderLines.Week := ReleasedProductionOrder."Week No.";
                ParentTransferorderLines."Arabic Description" := '';
                ParentTransferorderLines."Item No." := ProductionOrderComponents."Item No.";
                ParentTransferorderLines.Description := ProductionOrderComponents.Description;
                ParentTransferorderLines."Unit of Measure Code" := ProductionOrderComponents."Unit of Measure Code";
                ParentTransferorderLines."Due Date" := ProductionOrderComponents."Due Date";
                ParentTransferorderLines."Production order Qty" := ProductionOrderComponents."Expected Quantity";
                ParentTransferorderLines."Qty to Be Transferred" := ProductionOrderComponents."Expected Quantity";
                ParentTransferorderLines."Remaining Quantity" := 0;
                ParentTransferorderLines."Over Qty" := 0;
                ParentTransferorderLines.Date := DT2Date(ReleasedProductionOrder.SystemCreatedAt);
                ParentTransferorderLines."Transfer From Location" := ProductionOrderComponents."Transfer From Location";
                ParentTransferorderLines."Transfer To" := ReleasedProductionOrder."To Location";
                ParentTransferorderLines."Shortcut Dimension 1 Code" := ReleasedProductionOrder."Shortcut Dimension 1 Code";
                ParentTransferorderLines."Shortcut Dimension 2 Code" := ReleasedProductionOrder."Shortcut Dimension 2 Code";
                ParentTransferorderLines."Shortcut Dimension 3 Code" := '';
                ParentTransferorderLines."Shortcut Dimension 4 Code" := '';
                ParentTransferorderLines."Employee Dimension Code" := '';
                ParentTransferorderLines."Fully Processed" := false;
                ParentTransferorderLines."Partially Processed" := false;
                ParentTransferorderLines.Insert();

                ProductionOrderComponents.Processed := true;
                ProductionOrderComponents.Modify();
            until ProductionOrderComponents.Next() = 0;

        Page.Run(page::"Parent Transfer Order Card", ParentTransferOrder);


    end;

    procedure CreateParentTransferorderSelection(var ReleasedProductionOrders: Record "Production Order")
    var

        ParentTransferOrder: Record "Parent Transfer order";
        ParentTransferorderLines: Record "Parent Transfer Order Line";
        ProductionOrderComponents: Record "Prod. Order Component";
        LineNo: Integer;
        PTOCreated: Boolean;
    begin
        LineNo := 10000;
        PTOCreated := false;
        if ReleasedProductionOrders.FindSet() then
            repeat
                ReleasedProductionOrders.TestField("To Location");




                IF NOT PTOCreated then begin
                    ParentTransferOrder.Init();
                    ParentTransferOrder.Insert(true);
                    PTOCreated := true;
                end;

                Clear(ProductionOrderComponents);
                ProductionOrderComponents.SetRange(Status, ProductionOrderComponents.Status::Released);
                ProductionOrderComponents.SetRange("Prod. Order No.", ReleasedProductionOrders."No.");
                //  ProductionOrderComponents.SetFilter("Transfer From Location", '<> %1', '');
                ProductionOrderComponents.SetRange(Processed, false);
                if ProductionOrderComponents.FindSet() then
                    repeat

                        ProductionOrderComponents.TestField("Transfer From Location");
                        Clear(ParentTransferorderLines);
                        ParentTransferorderLines."Parent Transfer Order #" := ParentTransferOrder."Parent Transfer Order #";
                        ParentTransferorderLines."Line No." := LineNo;
                        LineNo := LineNo + 10000;
                        ParentTransferorderLines."Production order Description" := ReleasedProductionOrders.Description;
                        ParentTransferorderLines.Select := false;
                        ParentTransferorderLines."Prod. Order No." := ReleasedProductionOrders."No.";
                        ParentTransferorderLines."Prod. Order Line No." := ProductionOrderComponents."Prod. Order Line No.";
                        ParentTransferorderLines."Prod. Order Component Line No." := ProductionOrderComponents."Line No.";
                        ParentTransferorderLines.Week := ReleasedProductionOrders."Week No.";
                        ParentTransferorderLines."Arabic Description" := '';
                        ParentTransferorderLines."Item No." := ProductionOrderComponents."Item No.";
                        ParentTransferorderLines.Description := ProductionOrderComponents.Description;
                        ParentTransferorderLines."Unit of Measure Code" := ProductionOrderComponents."Unit of Measure Code";
                        ParentTransferorderLines."Due Date" := ProductionOrderComponents."Due Date";
                        ParentTransferorderLines."Production order Qty" := ProductionOrderComponents."Expected Quantity";
                        ParentTransferorderLines."Qty to Be Transferred" := ProductionOrderComponents."Expected Quantity";
                        ParentTransferorderLines."Remaining Quantity" := 0;
                        ParentTransferorderLines."Over Qty" := 0;
                        ParentTransferorderLines.Date := DT2Date(ReleasedProductionOrders.SystemCreatedAt);
                        ParentTransferorderLines."Transfer From Location" := ProductionOrderComponents."Transfer From Location";
                        ParentTransferorderLines."Transfer To" := ReleasedProductionOrders."To Location";
                        ParentTransferorderLines."Shortcut Dimension 1 Code" := ReleasedProductionOrders."Shortcut Dimension 1 Code";
                        ParentTransferorderLines."Shortcut Dimension 2 Code" := ReleasedProductionOrders."Shortcut Dimension 2 Code";
                        ParentTransferorderLines."Shortcut Dimension 3 Code" := '';
                        ParentTransferorderLines."Shortcut Dimension 4 Code" := '';
                        ParentTransferorderLines."Employee Dimension Code" := '';
                        ParentTransferorderLines."Fully Processed" := false;
                        ParentTransferorderLines."Partially Processed" := false;
                        ParentTransferorderLines.Insert();

                        ProductionOrderComponents.Processed := true;
                        ProductionOrderComponents.Modify();
                    until ProductionOrderComponents.Next() = 0;

            until ReleasedProductionOrders.Next() = 0;

        Page.Run(page::"Parent Transfer Order Card", ParentTransferOrder);


    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post",
                     'OnBeforePurchInvHeaderInsert', '', false, false)]
    local procedure CopyCashSupplierNameToPostedInv(
        PurchHeader: Record "Purchase Header";
        var PurchInvHeader: Record "Purch. Inv. Header")
    begin
        PurchInvHeader."Cash Supplier Name" := PurchHeader."Cash Supplier Name";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post",
                     'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure CopyCashSupplierNameToPostedRcpt(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WhseReceive: Boolean; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseShip: Boolean)
    begin

        PurchRcptHeader."Cash Supplier Name" := PurchaseHeader."Cash Supplier Name";
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInitGLEntry', '', false, false)]
    local procedure TransferForeignServiceToGLEntry(var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        GLEntry."Foreign Service" := GenJournalLine."Foreign Service";
        GLEntry."Description 2" := GenJournalLine."Description 2";
        GLEntry."Cash Client Name" := GenJournalLine."Cash Client Name";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesInvHeaderInsert', '', false, false)]
    local procedure CopyCashClientNameToPostedInv(var SalesInvHeader: Record "Sales Invoice Header"; var SalesHeader: Record "Sales Header")
    begin
        SalesInvHeader."Cash Client Name" := SalesHeader."Cash Client Name";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesCrMemoHeaderInsert', '', false, false)]
    local procedure CopyCashClientNameToPostedCrMemo(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SalesHeader: Record "Sales Header")
    begin
        SalesCrMemoHeader."Cash Client Name" := SalesHeader."Cash Client Name";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure CopyCashClientNameToGenJnlLine(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine."Cash Client Name" := SalesHeader."Cash Client Name";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterCopyCustLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure CopyCashClientNameToCustLedgEntry(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        CustLedgerEntry."Cash Client Name" := GenJournalLine."Cash Client Name";
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post", 'OnAfterPostJournalLine', '', false, false)]
    // local procedure TransferForeignServiceToPostedJnlLine(var PostedGenJournalLine: Record "Posted Gen. Journal Line"; GenJournalLine: Record "Gen. Journal Line")
    // begin
    //     PostedGenJournalLine."Foreign Service" := GenJournalLine."Foreign Service";
    //     PostedGenJournalLine.Modify();
    // end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", 'OnAfterPostWhseShipment', '', false, false)]
    local procedure OnAfterPostWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SuppressCommit: Boolean; var IsHandled: Boolean)
    var

        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
        TransferOrderHeader: Record "Transfer Header";
        ReleaseTransferDoc: Codeunit "Release Transfer Document";
        PostedwhseShipmentHeader: Record "Posted Whse. Shipment Header";
        postedWarehouseShipmentLine: Record "Posted Whse. Shipment Line";
        TransferOrder: record "Transfer Header";
    begin
        //  message('Warehouse Shipment %1 has been posted. You can subscribe to this event to perform additional actions after posting a warehouse shipment.', WarehouseShipmentHeader."No.");
        PostedwhseShipmentHeader.SetCurrentKey("No.");
        clear(PostedwhseShipmentHeader);
        PostedwhseShipmentHeader.SetRange("Whse. Shipment No.", WarehouseShipmentHeader."No.");
        IF PostedwhseShipmentHeader.FindFirst() then begin
            clear(postedWarehouseShipmentLine);
            postedWarehouseShipmentLine.SetRange("No.", PostedwhseShipmentHeader."No.");
            if postedWarehouseShipmentLine.FindFirst() then begin
                //  IF postedWarehouseShipmentLine."Source Document" <> postedWarehouseShipmentLine."Source Document"::"Outbound Transfer" then begin
                clear(TransferOrder);
                IF TransferOrder.Get(postedWarehouseShipmentLine."Source No.") then begin//only for transfer orders
                    IF TransferOrder."Transfer-to Code" = 'FC1-WP-PRD' then begin//only to the production warehouse do the below
                        if not Confirm('The shipment has been posted.\Do you want Navigate to the Transfer order to create a Warehouse Receipt?', true) then
                            exit;

                        Page.Run(page::"Transfer Order", TransferOrder);
                    end;
                end;
            end;


        end;

    END;



    procedure CreateTransferOrderFromFinishedPO(var FinishedProdOrder: Record "Production Order")
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InventorySetup: Record "Inventory Setup";
        Location: Record Location;
        LocationList: Page "Location List";
        NoSeriesMgt: Codeunit "No. Series";
        TransferOrderNo: Code[20];
        TransferToLocation: Code[10];
    begin
        if FinishedProdOrder.FindSet() then
            repeat
                FinishedProdOrder.TestField("Source No.");
                FinishedProdOrder.TestField("Location Code");
                FinishedProdOrder.TestField(Quantity);

                //    LocationList.LookupMode(true);
                //  if LocationList.RunModal() <> Action::LookupOK then
                //      exit;
                //    LocationList.GetRecord(Location);
                //   TransferToLocation := Location.Code;

                //  if FinishedProdOrder."Location Code" = TransferToLocation then
                //     Error('Transfer-from and Transfer-to location cannot be the same.');

                InventorySetup.Get();
                InventorySetup.TestField("Transfer Order Nos.");

                TransferHeader.Init();
                TransferOrderNo := NoSeriesMgt.GetNextNo(InventorySetup."Transfer Order Nos.", WorkDate(), true);
                TransferHeader."No." := TransferOrderNo;
                TransferHeader.Validate("Transfer-from Code", FinishedProdOrder."Location Code");
                TransferHeader.Validate("Transfer-to Code", 'WH-SL-FG');
                TransferHeader.Validate("In-Transit Code", 'WH-TR-001');
                TransferHeader.Validate("Posting Date", FinishedProdOrder."Ending Date");
                TransferHeader."Direct Transfer" := false;
                TransferHeader."Production Order No." := FinishedProdOrder."No.";
                TransferHeader."Production Order Status" := "Production Order Status"::Finished;
                TransferHeader.Insert(true);

                TransferLine.Init();
                TransferLine."Document No." := TransferOrderNo;
                TransferLine."Line No." := 10000;
                TransferLine.Validate("Item No.", FinishedProdOrder."Source No.");
                TransferLine.Validate(Quantity, FinishedProdOrder.Quantity);
                TransferLine.Insert(true);

                FinishedProdOrder."Transfer Created" := true;
                FinishedProdOrder.Modify();
            until FinishedProdOrder.Next() = 0;
        Page.Run(Page::"Transfer Orders", TransferHeader);
    end;

    procedure CreateReverseTransferOrder(TransRcptHeader: Record "Transfer Receipt Header")
    var
        TransRcptLine: Record "Transfer Receipt Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InventorySetup: Record "Inventory Setup";
        NoSeriesMgt: Codeunit "No. Series";
        TransferOrderNo: Code[20];
        LineNo: Integer;
        ConfirmReverseQst: Label 'Create a transfer order that moves the items on posted transfer receipt %1 back from %2 to %3?', Comment = '%1 = receipt no., %2 = transfer-to code, %3 = transfer-from code';
        NoLinesErr: Label 'Posted transfer receipt %1 has no item lines to reverse.', Comment = '%1 = receipt no.';
    begin
        TransRcptHeader.TestField("Transfer-from Code");
        TransRcptHeader.TestField("Transfer-to Code");

        TransRcptLine.SetRange("Document No.", TransRcptHeader."No.");
        TransRcptLine.SetFilter("Item No.", '<>%1', '');
        TransRcptLine.SetFilter(Quantity, '<>%1', 0);
        if TransRcptLine.IsEmpty() then
            Error(NoLinesErr, TransRcptHeader."No.");

        if not Confirm(ConfirmReverseQst, false, TransRcptHeader."No.", TransRcptHeader."Transfer-to Code", TransRcptHeader."Transfer-from Code") then
            exit;

        //   InventorySetup.Get();
        //  InventorySetup.TestField("Transfer Order Nos.");

        //  TransferOrderNo := NoSeriesMgt.GetNextNo(InventorySetup."Transfer Order Nos.", WorkDate(), true);

        TransferHeader.Init();
        TransferHeader.Insert(true);
        //  TransferHeader."No." := TransferOrderNo;
        // Locations are swapped: the receipt's destination becomes the new order's source.
        TransferHeader.Validate("Transfer-from Code", TransRcptHeader."Transfer-to Code");
        TransferHeader.Validate("Transfer-to Code", TransRcptHeader."Transfer-from Code");
        TransferHeader.Validate("Direct Transfer", TransRcptHeader."Direct Transfer");
        if not TransRcptHeader."Direct Transfer" then
            TransferHeader.Validate("In-Transit Code", TransRcptHeader."In-Transit Code");
        TransferHeader.Validate("Posting Date", WorkDate());
        TransferHeader.Validate("Shipment Date", WorkDate());
        TransferHeader.Validate("Receipt Date", WorkDate());
        TransferHeader."Shortcut Dimension 1 Code" := TransRcptHeader."Shortcut Dimension 1 Code";
        TransferHeader."Shortcut Dimension 2 Code" := TransRcptHeader."Shortcut Dimension 2 Code";
        TransferHeader."Dimension Set ID" := TransRcptHeader."Dimension Set ID";
        TransferHeader."Parent Transfer Order #" := TransRcptHeader."Parent Transfer Order #";
        TransferHeader."Production Order No." := TransRcptHeader."Production Order No.";
        TransferHeader.Modify();

        TransRcptLine.FindSet();
        repeat
            LineNo += 10000;
            TransferLine.Init();
            TransferLine."Document No." := TransferHeader."No.";
            TransferLine."Line No." := LineNo;
            TransferLine.Validate("Item No.", TransRcptLine."Item No.");
            if TransRcptLine."Variant Code" <> '' then
                TransferLine.Validate("Variant Code", TransRcptLine."Variant Code");
            if TransRcptLine."Unit of Measure Code" <> '' then
                TransferLine.Validate("Unit of Measure Code", TransRcptLine."Unit of Measure Code");
            TransferLine.Validate(Quantity, TransRcptLine.Quantity);
            // The bin the items were received into is the bin they now ship out of.
            if TransRcptLine."Transfer-To Bin Code" <> '' then
                TransferLine.Validate("Transfer-from Bin Code", TransRcptLine."Transfer-To Bin Code");
            TransferLine.Description := TransRcptLine.Description;
            TransferLine."Description 2" := TransRcptLine."Description 2";
            TransferLine."Shortcut Dimension 1 Code" := TransRcptLine."Shortcut Dimension 1 Code";
            TransferLine."Shortcut Dimension 2 Code" := TransRcptLine."Shortcut Dimension 2 Code";
            TransferLine."Dimension Set ID" := TransRcptLine."Dimension Set ID";
            TransferLine.Insert(true);
        until TransRcptLine.Next() = 0;

        Page.Run(Page::"Transfer Order", TransferHeader);
    end;

    // Default costing method for new items is Average instead of FIFO
    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterInsertEvent, '', false, false)]
    local procedure SetAverageCostingMethodOnBeforeInsertItem(var Rec: Record Item)
    begin
        if Rec.IsTemporary() then
            exit;

        if Rec."Costing Method" = Rec."Costing Method"::FIFO then
            Rec."Costing Method" := Rec."Costing Method"::Average;
    end;





    var
        myInt: Integer;
}