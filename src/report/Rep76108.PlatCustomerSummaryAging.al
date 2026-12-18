

report 76108 "Plat. Customer - Summary Aging"
{
    AdditionalSearchTerms = 'Platinum customer balance,payment due';
    ApplicationArea = Basic, Suite;
    Caption = 'Platinum Customer - Summary Aging';
    ToolTip = 'View, print, or save a summary of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;
    DefaultRenderingLayout = RDLCLayout;


    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Search Name", "Customer Posting Group", "Currency Filter";
            column(COMPANYNAME; COMPANYPROPERTY.DisplayName())
            {
            }
            column(CompanyPicture; CompanyInfo.Picture)
            {
            }
            column(SigmaLogo; CompanyInfo.SigmaLogo)
            {
            }
            column(HonorLogo; CompanyInfo.HonorLogo)
            {
            }
            column(CompanyAddr1; CompanyAddr[1])
            {
            }
            column(CompanyAddressText; CompanyAddressText)
            {
            }
            column(CompanyContactText; CompanyContactText)
            {
            }
            column(PrintAmountsInLCY; PrintAmountsInLCY)
            {
            }
            column(CustFilter; CustFilter)
            {
            }
            column(PeriodStartDate_2_; Format(PeriodStartDate[2]))
            {
            }
            column(PeriodStartDate_3_; Format(PeriodStartDate[3]))
            {
            }
            column(PeriodStartDate_4_; Format(PeriodStartDate[4]))
            {
            }
            column(PeriodStartDate_3_1; Format(PeriodStartDate[3] - 1))
            {
            }
            column(PeriodStartDate_4_1; Format(PeriodStartDate[4] - 1))
            {
            }
            column(PeriodStartDate_5_1; Format(PeriodStartDate[5] - 1))
            {
            }
            column(PeriodCaption_2_; PeriodCaption[2])
            {
            }
            column(PeriodCaption_3_; PeriodCaption[3])
            {
            }
            column(PeriodCaption_4_; PeriodCaption[4])
            {
            }
            column(PeriodCaption_5_; PeriodCaption[5])
            {
            }
            column(PeriodCaption_6_; PeriodCaption[6])
            {
            }
            column(CustBalanceDueLCY_1_; CustBalanceDueLCY[1])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_2_; CustBalanceDueLCY[2])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_3_; CustBalanceDueLCY[3])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_4_; CustBalanceDueLCY[4])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_5_; CustBalanceDueLCY[5])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_6_; CustBalanceDueLCY[6])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDueLCY_7_; CustBalanceDueLCY[7])
            {
                AutoFormatType = 1;
            }
            column(TotalCustBalanceLCY; TotalCustBalanceLCY)
            {
                AutoFormatType = 1;
            }
            column(LineTotalCustBalance; LineTotalCustBalance)
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_7_; CustBalanceDue[7])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_6_; CustBalanceDue[6])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_5_; CustBalanceDue[5])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_4_; CustBalanceDue[4])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_3_; CustBalanceDue[3])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_2_; CustBalanceDue[2])
            {
                AutoFormatType = 1;
            }
            column(CustBalanceDue_1_; CustBalanceDue[1])
            {
                AutoFormatType = 1;
            }
            column(Customer_Name; Name)
            {
            }
            column(Customer_No_; "No.")
            {
            }
            column(InCustBalanceDueLCY_1; InCustBalanceDueLCY[1])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_2; InCustBalanceDueLCY[2])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_3; InCustBalanceDueLCY[3])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_4; InCustBalanceDueLCY[4])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_5; InCustBalanceDueLCY[5])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_6; InCustBalanceDueLCY[6])
            {
                AutoFormatType = 1;
            }
            column(InCustBalanceDueLCY_7; InCustBalanceDueLCY[7])
            {
                AutoFormatType = 1;
            }
            column(Customer_Summary_AgingCaption; Customer_Summary_AgingCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(All_amounts_are_in_LCYCaption; All_amounts_are_in_LCYCaptionLbl)
            {
            }
            column(Balance_DueCaption; Balance_DueCaptionLbl)
            {
            }
            column(Customer_No_Caption; FieldCaption("No."))
            {
            }
            column(Customer_NameCaption; FieldCaption(Name))
            {
            }
            column(CustBalanceDue_1_Caption; PeriodCaption[1])
            {
            }
            column(CustBalanceDue_5_Caption; PeriodCaption[7])
            {
            }
            column(LineTotalCustBalanceCaption; LineTotalCustBalanceCaptionLbl)
            {
            }
            column(Total_LCY_Caption; Total_LCY_CaptionLbl)
            {
            }
            column(PrintLine; PrintLine)
            {
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                column(LineTotalCustBalance_Control67; LineTotalCustBalance)
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_7_Control65; CustBalanceDue[7])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_6_Control66; CustBalanceDue[6])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_5_Control68; CustBalanceDue[5])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_4_Control69; CustBalanceDue[4])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_3_Control70; CustBalanceDue[3])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_2_Control71; CustBalanceDue[2])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(CustBalanceDue_1_Control72; CustBalanceDue[1])
                {
                    AutoFormatExpression = TempCurrency.Code;
                    AutoFormatType = 1;
                }
                column(Currency2_Code; TempCurrency.Code)
                {
                }
                column(Customer_Name_Control74; Customer.Name)
                {
                }
                column(Customer_No_Control75; Customer."No.")
                {
                }

                trigger OnAfterGetRecord()
                var
                    CustLedgEntry: Record "Cust. Ledger Entry";
                begin
                    if Number = 1 then
                        TempCurrency.Find('-')
                    else
                        if TempCurrency.Next() = 0 then
                            CurrReport.Break();
                    TempCurrency.CalcFields("Cust. Ledg. Entries in Filter");
                    if not TempCurrency."Cust. Ledg. Entries in Filter" then
                        CurrReport.Skip();

                    PrintLine := false;
                    LineTotalCustBalance := 0;
                    Clear(CustBalanceDue);
                    SetDueFilters(CustLedgEntry, Customer."No.");
                    CustLedgEntry.SetRange("Currency Code", TempCurrency.Code);
                    OnBeforeFillColumnsInteger(Customer, CustLedgEntry);
                    CustLedgEntry.SetAutoCalcFields("Remaining Amount");
                    if CustLedgEntry.FindSet() then
                        repeat
                            CustBalanceDue[GetPeriodNo(CustLedgEntry."Due Date")] += CustLedgEntry."Remaining Amount";
                        until CustLedgEntry.Next() = 0;

                    for i := 1 to 7 do begin
                        InCustBalanceDueLCY[i] := InCustBalanceDueLCY2[i];
                        if CustBalanceDue[i] <> 0 then
                            PrintLine := true;
                        LineTotalCustBalance := LineTotalCustBalance + CustBalanceDue[i];
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if PrintAmountsInLCY or not PrintLine then
                        CurrReport.Break();
                    TempCurrency.Reset();
                    TempCurrency.SetRange("Customer Filter", Customer."No.");
                    Customer.CopyFilter("Currency Filter", TempCurrency.Code);
                    if (Customer.GetFilter("Global Dimension 1 Filter") <> '') or
                       (Customer.GetFilter("Global Dimension 2 Filter") <> '')
                    then begin
                        Customer.CopyFilter("Global Dimension 1 Filter", TempCurrency."Global Dimension 1 Filter");
                        Customer.CopyFilter("Global Dimension 2 Filter", TempCurrency."Global Dimension 2 Filter");
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                CustLedgEntry: Record "Cust. Ledger Entry";
                FilteredCustomer: Record Customer;
            begin
                FilteredCustomer.CopyFilters(Customer);
                FilteredCustomer.SetFilter("Date Filter", '..%1', PeriodStartDate[1]);
                FilteredCustomer.SetRange("No.", "No.");
                if FilteredCustomer.IsEmpty() then
                    CurrReport.Skip();

                PrintLine := false;
                LineTotalCustBalance := 0;
                Clear(CustBalanceDueLCY);
                SetDueFilters(CustLedgEntry, "No.");
                CopyFilter("Currency Filter", CustLedgEntry."Currency Code");
                OnBeforeFillColumnsCustomer(Customer, CustLedgEntry);
                CustLedgEntry.SetAutoCalcFields("Remaining Amt. (LCY)");
                if CustLedgEntry.FindSet() then
                    repeat
                        CustBalanceDueLCY[GetPeriodNo(CustLedgEntry."Due Date")] += CustLedgEntry."Remaining Amt. (LCY)";
                    until CustLedgEntry.Next() = 0;

                for i := 1 to 7 do begin
                    CustBalanceDue[i] := CustBalanceDueLCY[i];
                    if PrintAmountsInLCY then
                        InCustBalanceDueLCY[i] += CustBalanceDueLCY[i]
                    else
                        InCustBalanceDueLCY2[i] += CustBalanceDueLCY[i];
                    if CustBalanceDue[i] <> 0 then
                        PrintLine := true;
                    LineTotalCustBalance := LineTotalCustBalance + CustBalanceDueLCY[i];
                    TotalCustBalanceLCY := TotalCustBalanceLCY + CustBalanceDueLCY[i];
                end;

                if not PrintLine then
                    CurrReport.Skip();
            end;

            trigger OnPreDataItem()
            begin
                Clear(CustBalanceDue);
                Clear(CustBalanceDueLCY);
                Clear(TotalCustBalanceLCY);
                TempCurrency.Code := '';
                TempCurrency.Insert();
                if Currency.Find('-') then
                    repeat
                        TempCurrency := Currency;
                        TempCurrency.Insert();
                    until Currency.Next() = 0;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(StartingDate; PeriodStartDate[1])
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Starting Date';
                        NotBlank = true;
                        ToolTip = 'Specifies the date the days past due are counted back from. Entries due after this date (not yet due) are not shown.';
                    }
                    field(PeriodLength; PeriodLengthReq)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Period Length';
                        ToolTip = 'Specifies the length of each of the three periods. For example, enter "1M" for one month.';
                    }
                    field(ShowAmountsInLCY; PrintAmountsInLCY)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies that you want amounts in the report to be displayed in LCY. Leave this field blank if you want to see amounts in foreign currencies.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if PeriodStartDate[1] = 0D then
                PeriodStartDate[1] := WorkDate();
            if Format(PeriodLengthReq) = '' then
                Evaluate(PeriodLengthReq, '<1M>');
        end;
    }

    rendering
    {
        layout("RDLCLayout")
        {
            Type = RDLC;
            LayoutFile = 'src\Reports Layouts\CustomerSummaryAging.rdl';
            Caption = 'Standard Sales Order Confirmation (RDLC)';
            Summary = 'Detailed layout with all fields.';
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    var
        FormatDocument: Codeunit "Format Document";
    begin
        CustFilter := FormatDocument.GetRecordFiltersWithCaptions(Customer);
        SetCompanyInformation();
        // Count backward from the starting date: PeriodStartDate[i + 1] is the oldest due date in bucket i
        Evaluate(BackwardPeriodLength, '<-' + DelChr(Format(PeriodLengthReq), '=', '<>') + '>');
        for i := 2 to 7 do
            PeriodStartDate[i] := CalcDate(BackwardPeriodLength, PeriodStartDate[i - 1]);
        PeriodStartDate[8] := 0D;

        // Show days past due (e.g. 0-15, 16-30, ... 76-90, more than 90) instead of date ranges in the column headers
        PeriodCaption[1] := StrSubstNo(DaysFromToCaptionLbl, 0, PeriodStartDate[1] - PeriodStartDate[2]);
        for i := 2 to 6 do
            PeriodCaption[i] := StrSubstNo(DaysFromToCaptionLbl, PeriodStartDate[1] - PeriodStartDate[i] + 1, PeriodStartDate[1] - PeriodStartDate[i + 1]);
        PeriodCaption[7] := StrSubstNo(DaysMoreThanCaptionLbl, PeriodStartDate[1] - PeriodStartDate[7]);
    end;

    var
        CompanyInfo: Record "Company Information";
        Currency: Record Currency;
        TempCurrency: Record Currency temporary;
        PeriodLengthReq: DateFormula;
        BackwardPeriodLength: DateFormula;
        CustFilter: Text;
        PrintAmountsInLCY: Boolean;
        PeriodStartDate: array[8] of Date;
        CustBalanceDue: array[7] of Decimal;
        CustBalanceDueLCY: array[7] of Decimal;
        LineTotalCustBalance: Decimal;
        TotalCustBalanceLCY: Decimal;
        PrintLine: Boolean;
        i: Integer;
        InCustBalanceDueLCY: array[7] of Decimal;
        InCustBalanceDueLCY2: array[7] of Decimal;
        Customer_Summary_AgingCaptionLbl: Label 'Customer - Summary Aging';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        All_amounts_are_in_LCYCaptionLbl: Label 'All amounts are in LCY';
        Balance_DueCaptionLbl: Label 'Balance Due';
        PeriodCaption: array[7] of Text;
        CompanyAddr: array[8] of Text[100];
        CompanyAddressText: Text;
        CompanyContactText: Text;
        DaysFromToCaptionLbl: Label '%1 to %2 Days', Comment = '%1 = from day, %2 = to day';
        DaysMoreThanCaptionLbl: Label 'More than %1 Days', Comment = '%1 = number of days';
        LineTotalCustBalanceCaptionLbl: Label 'Balance';
        Total_LCY_CaptionLbl: Label 'Total (LCY)';

    // Open entries that are due: current Due Date on or before the starting date
    local procedure SetDueFilters(var CustLedgEntry: Record "Cust. Ledger Entry"; CustomerNo: Code[20])
    begin
        CustLedgEntry.SetCurrentKey("Customer No.", Open, Positive, "Due Date");
        CustLedgEntry.SetRange("Customer No.", CustomerNo);
        CustLedgEntry.SetRange(Open, true);
        CustLedgEntry.SetFilter("Due Date", '..%1', PeriodStartDate[1]);
    end;

    // Bucket 1 covers day 0 (due on the starting date) back to the end of the first period;
    // each later bucket starts the day before the previous one ends
    local procedure GetPeriodNo(DueDate: Date): Integer
    var
        PeriodNo: Integer;
    begin
        for PeriodNo := 1 to 6 do
            if DueDate >= PeriodStartDate[PeriodNo + 1] then
                exit(PeriodNo);
        exit(7);
    end;

    // Company name, address lines and contact details for the page header
    local procedure SetCompanyInformation()
    var
        FormatAddress: Codeunit "Format Address";
        LineNo: Integer;
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture, SigmaLogo, HonorLogo);
        FormatAddress.Company(CompanyAddr, CompanyInfo);

        for LineNo := 2 to ArrayLen(CompanyAddr) do
            AddLine(CompanyAddressText, CompanyAddr[LineNo]);

        AddCaptionLine(CompanyContactText, CompanyInfo.FieldCaption("Phone No."), CompanyInfo."Phone No.");
        AddCaptionLine(CompanyContactText, CompanyInfo.FieldCaption("E-Mail"), CompanyInfo."E-Mail");
        AddCaptionLine(CompanyContactText, CompanyInfo.FieldCaption("Home Page"), CompanyInfo."Home Page");
        AddCaptionLine(CompanyContactText, CompanyInfo.FieldCaption("VAT Registration No."), CompanyInfo."VAT Registration No.");
    end;

    local procedure AddCaptionLine(var Lines: Text; Caption: Text; Value: Text)
    begin
        if Value <> '' then
            AddLine(Lines, Caption + ': ' + Value);
    end;

    local procedure AddLine(var Lines: Text; Line: Text)
    var
        TypeHelper: Codeunit "Type Helper";
    begin
        if Line = '' then
            exit;
        if Lines <> '' then
            Lines += TypeHelper.CRLFSeparator();
        Lines += Line;
    end;

    /// <summary>
    /// Initializes the report request options for the Customer Summary Aging report.
    /// </summary>
    /// <param name="NewStartingDate">The starting date for the aging periods.</param>
    /// <param name="SetPeriodLength">The period length formula as text.</param>
    /// <param name="ShowAmountInLCY">True to show amounts in local currency.</param>
    procedure InitializeRequest(NewStartingDate: Date; SetPeriodLength: Text[1024]; ShowAmountInLCY: Boolean)
    begin
        PeriodStartDate[1] := NewStartingDate;
        Evaluate(PeriodLengthReq, SetPeriodLength);
        PrintAmountsInLCY := ShowAmountInLCY;
    end;

    /// <summary>
    /// Raised before filling aging columns when processing integer records.
    /// </summary>
    /// <param name="Customer">The current customer record.</param>
    /// <param name="CustLedgEntry">The customer ledger entry for filtering.</param>
    [IntegrationEvent(false, false)]
    procedure OnBeforeFillColumnsInteger(var Customer: Record Customer; var CustLedgEntry: Record "Cust. Ledger Entry")
    begin
    end;

    /// <summary>
    /// Raised before filling aging columns when processing customer records.
    /// </summary>
    /// <param name="Customer">The current customer record.</param>
    /// <param name="CustLedgEntry">The customer ledger entry for filtering.</param>
    [IntegrationEvent(false, false)]
    procedure OnBeforeFillColumnsCustomer(var Customer: Record Customer; var CustLedgEntry: Record "Cust. Ledger Entry")
    begin
    end;
}

