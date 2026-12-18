page 76107 "Posted Sales Inv. Line Copies"
{
    ApplicationArea = All;
    Caption = 'Posted Sales Invoice Line Jan/Feb';
    PageType = List;
    SourceTable = "Posted Sales Invoice Line Copy";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the number of the posted sales invoice.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the line number on the invoice, for example 10000, 20000. Each line of the same invoice needs a different number.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the posting date of the invoice.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the number of the customer the items were sold to.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the name of the customer the items were sold to.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the type of the invoice line.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the item, resource, G/L account, fixed asset or charge on the line.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the line.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the location the items were shipped from.';
                }
                field(No2; Rec.No2)
                {
                    ToolTip = 'Specifies the alternative item number of the line.';
                }

                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity invoiced.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the currency of the invoice. Blank means local currency.';
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ToolTip = 'Specifies the currency factor of the invoice.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the unit of measure of the line.';
                }
                field("Unit Price Excl. VAT"; Rec."Unit Price Excl. VAT")
                {
                    ToolTip = 'Specifies the unit price of the line, excluding VAT.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the line amount excluding VAT, after discounts.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ToolTip = 'Specifies the line discount percentage.';
                }
                field("Order Line No."; Rec."Order Line No.")
                {
                    ToolTip = 'Specifies the line number of the sales order the line was posted from.';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer posting group of the posted sales invoice that this line belongs to.';
                }
            }
        }
    }
}
