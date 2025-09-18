codeunit 55002 "APP_SubscribersCodeunits_PIL"
{
    // Place event subscribers for codeunits in this codeunit.
    // Recommendations:
    // - Group events for objects, functional areas etc. using regions.
    // - Use one-line event procedures if possible, calling additional code in other objects.

    #region MethodName
    // Group events using region
    #endregion MethodName

    Access = Internal; // Contains subscribers only. No public access.
    Permissions = tabledata "Sales Invoice Header" = rmid;

    #region SalesPost
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostCustomerEntry, '', false, false)]
    local procedure "Sales-Post_OnAfterPostCustomerEntry"(var GenJnlLine: Record "Gen. Journal Line"; var SalesHeader: Record "Sales Header"; var TotalSalesLine: Record "Sales Line"; var TotalSalesLineLCY: Record "Sales Line"; CommitIsSuppressed: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        SalesHeader."Your Reference" := 'TEST 1234';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeUpdateSalesHeader, '', false, false)]
    local procedure "Sales-Post_OnBeforeUpdateSalesHeader"(var CustLedgerEntry: Record "Cust. Ledger Entry"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; GenJnlLineDocType: Option; var IsHandled: Boolean; GenJnlLineDocNo: Code[20]; PreviewMode: Boolean; var SalesHeader: Record "Sales Header")
    begin
        case GenJnlLineDocType of
            2:
                begin
                    SalesInvoiceHeader."Your Reference" := SalesHeader."Your Reference";
                    SalesInvoiceHeader.Modify();
                end;
        end;
    end;


    #endregion SalesPost
}