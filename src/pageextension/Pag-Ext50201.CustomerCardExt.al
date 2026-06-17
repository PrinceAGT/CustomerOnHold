pageextension 50201 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            field("Hold"; Rec."Hold")
            {
                ApplicationArea = All;
            }
            field("Hold Days"; Rec."Hold Days")
            {
                ApplicationArea = All;
            }
            field("Hold Start Date"; Rec."Hold Start Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}