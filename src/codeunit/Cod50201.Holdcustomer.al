codeunit 50201 "Hold Customer"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesDoc, '', true, true)]
    local procedure RestrictCustomerFromPost(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        Customer: Record Customer;
    begin
        if Customer.Get(SalesHeader."Sell-to Customer No.") then
            CheckCustomerHold(Customer, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeReleaseSalesDoc, '', true, true)]
    local procedure RestrictCustomerFromRelease(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        Customer: Record Customer;

    begin
        if Customer.Get(SalesHeader."Sell-to Customer No.") then
            CheckCustomerHold(Customer, IsHandled);
    end;

    local procedure CheckCustomerHold(var Customer: Record Customer; var IsHandled: Boolean)
    var
        HoldExpireDate: Date;
    begin
        if not Customer."Hold" then
            exit;

        if Customer."Hold Days" > 0 then begin
            HoldExpireDate := CalcDate('<+' + Format(Customer."Hold Days" - 1) + 'D>',
                Customer."Hold Start Date");

            if WorkDate() > HoldExpireDate then begin
                Customer."Hold" := false;
                Customer."Hold Days" := 0;
                Customer."Hold Start Date" := 0D;
                Customer.Modify(true);
                exit;
            end;

            Message('Customer %1 is on hold until %2.\Posting and releasing is not allowed.',
               Customer.Name, HoldExpireDate);
            IsHandled := true;
        end
    end;
}