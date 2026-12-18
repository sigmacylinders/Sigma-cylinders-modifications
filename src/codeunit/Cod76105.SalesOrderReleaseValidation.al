codeunit 76105 "Sales Order Release Validation"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    local procedure CheckCashClientNameOnRelease(var SalesHeader: Record "Sales Header")
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        SalesSetup.Get();
        if SalesSetup."Cash Client Number" = '' then
            exit;

        if SalesHeader."Sell-to Customer No." <> SalesSetup."Cash Client Number" then
            exit;

        if SalesHeader."Cash Client Name" = '' then
            Error('Cash Client Name must be filled in on Sales Order %1 before it can be released, because customer %2 is the cash client.', SalesHeader."No.", SalesHeader."Sell-to Customer No.");
    end;
}
