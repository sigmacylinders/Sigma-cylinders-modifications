pageextension 76100 "item list extension SCM" extends "Item List"
{
    layout
    {
        // Add changes to page layout here
        // addafter("No.")
        // {
        //     field("No. 2"; Rec."No. 2")
        //     {
        //         ApplicationArea = All;
        //         ToolTip = 'Specifies the alternative number of the item.';
        //     }
        // }
        addafter("Item Category Code")
        {
            field("Category 2 Code"; Rec."Category 2 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the second category code of the item.';
            }
            field("Category 3 Code"; Rec."Category 3 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the third category code of the item.';
            }
            field("Category 4 Code"; Rec."Category 4 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the fourth category code of the item.';
            }
            field("Category 5 Code"; Rec."Category 5 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the fifth category code of the item.';
            }
            field("Category 6 Code"; Rec."Category 6 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the sixth category code of the item.';
            }
        }

        addafter(description)
        {
            field(Classification; Rec.Classification)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the procurement and usage classification of the item: Active, New, Preferred, Restricted, Phased Out, Obsolete, Inactive, or Archived.';
            }
            field("Sort Code"; Rec."Sort Code")
            {
                ApplicationArea = All;
            }
            field("Engineering Code"; Rec."Engineering Code")
            {
                ApplicationArea = All;
            }
            field("Cylinder Category"; Rec."Cylinder Category")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the cylinder category of the item.';
            }
            field("Buyer Group"; Rec."Buyer Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the buyer group of the item.';
            }
            field(Scrap; Rec.Scrap)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Scrap field.', Comment = '%';
            }

        }
    }

    actions
    {
        // Add changes to page actions here
        addafter(FilterByAttributes)//platinum
        {
            action("Filter by Location")
            {
                ApplicationArea = All;
                Caption = 'Filter by location', comment = 'NLB="YourLanguageCaption"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = EditFilter;

                trigger OnAction()
                var
                    LocationCode: Code[10];
                begin
                    if not GetLocationInput(LocationCode) then
                        exit;

                    Rec.FilterGroup(0);
                    Rec.MarkedOnly(false);
                    Rec.SetFilter(Inventory, '<> %1', 0);

                    if LocationCode <> '' then
                        Rec.SetFilter("Location Filter", LocationCode);
                end;
            }
            action("Clear Location Filters")
            {
                ApplicationArea = All;
                Caption = 'Clear Location Filters';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ClearFilter;

                trigger OnAction()
                begin
                    Rec.FilterGroup(0);
                    Rec.SetRange(Inventory);
                    Rec.SetRange("Location Filter");
                    Rec.MarkedOnly(false);
                end;
            }
        }

        addafter("Inventory by Location")
        {
            action("Inventory by Location Sigma")
            {
                ApplicationArea = InventoryAnalysis;
                Caption = 'Analyze Inventory by Location Sigma';
                Image = NonStockItem;
                RunObject = Query "Inventory by Location Sigma";
                ToolTip = 'Analyze (group, summarize, pivot) your Item Ledger Entries with related Location master data.';
            }
        }

    }
    local procedure GetLocationInput(var LocationCode: Code[10]): Boolean
    var
        Location: Record Location;
        LocationList: Page "Location List";
    begin
        LocationList.LookupMode(true);
        if LocationList.RunModal() = Action::LookupOK then begin
            LocationList.GetRecord(Location);
            LocationCode := Location.Code;
            exit(true);
        end;
        exit(false);
    end;


    var
        myInt: Integer;
}