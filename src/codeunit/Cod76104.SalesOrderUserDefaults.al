codeunit 76104 "Sales Order User Defaults"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure SetUserDefaultsOnInitRecord(var Rec: Record "Sales Header")
    begin
        ApplyUserDefaults(Rec);
    end;

    // Selecting the customer overwrites location and dimensions from the customer card, so re-apply the user defaults afterwards
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure SetUserDefaultsOnAfterValidateSellToCustomer(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if Rec."Sell-to Customer No." <> xRec."Sell-to Customer No." then
            ApplyUserDefaults(Rec);
    end;

    local procedure ApplyUserDefaults(var SalesHeader: Record "Sales Header")
    var
        CompanyInfo: Record "Company Information";
        UserSetup: Record "User Setup";
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if not CompanyInfo.Get() then
            exit;
        if not CompanyInfo."Enable User Sales Loc./Branch" then
            exit;

        UserSetup.Get(UserId());
        UserSetup.TestField("Sales Location Code");
        UserSetup.TestField("Branch Code");

        SalesHeader.Validate("Location Code", UserSetup."Sales Location Code");
        SalesHeader.ValidateShortcutDimCode(2, UserSetup."Branch Code");
        if CompanyInfo."Default Sales Department Code" <> '' then
            SalesHeader.ValidateShortcutDimCode(3, CompanyInfo."Default Sales Department Code");
    end;
}
