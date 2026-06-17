tableextension 50201 "Customer Ext" extends Customer
{
    fields
    {
        field(50200; "Hold"; Boolean)
        {
            Caption = 'Hold';
            DataClassification = CustomerContent;

             trigger OnValidate()
            begin
                if Rec."Hold" then
                    Rec."Hold Start Date" := Today
                else begin
                    Rec."Hold Start Date" := 0D;
                    Rec."Hold Days" := 0;
                end;
            end;
            
        }
        field(50201; "Hold Days"; Integer)
        {
            Caption = 'Hold Days';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Rec."Hold Days" < 0 then
                    Error('Hold Days cannot be negative');
            end;

        }
        field(50202; "Hold Start Date"; Date)
        {
            Caption = 'Hold Start Date';
            DataClassification = CustomerContent;
        }
    }
}