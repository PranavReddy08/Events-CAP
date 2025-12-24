namespace ust.po;

using {
    managed,
    Currency
} from '@sap/cds/common';

type Status : String enum {
    Draft;
    Submitted;
    Approved;
    Rejected;
    Closed;
    Cancelled;
};

entity POHeader : managed {
    key POID         : UUID not null;
        PONumber     : String;
        CompanyCode  : String(10) not null;
        Currency     : Currency;
        DocumentDate : Date;
        DelivaryDate : Date;
        PaymentTerms : Integer;
        TotalPOValue : Decimal(10, 2);
        Status       : Status;
        ApprovedBy   : String(20);
        ApprovedAt   : Timestamp;
        Remarks      : String(100);
        to_poitems   : Composition of many POItems
                           on to_poitems.PO = $self;
}

entity POItems {
    key POItemID         : UUID;
        PO               : Association to POHeader;
        LineItemNo       : Integer;
        Description      : String(100);
        Quantity         : Integer;
        UoM              : String(10);
        NetPrice         : Decimal(10, 2);
        DiscountPercent  : Decimal(5, 2);
        GSTPercent       : Decimal(5, 2);
        NetValue         : Decimal(10, 2) = (
            Quantity * NetPrice
        )-(
            Quantity * NetPrice
        ) * DiscountPercent / 100;
        ReceivedQuantity : Integer;
        OpenQuantity     : String;
        Status           : String enum {
            Open;
            PartiallyReceived;
            FullyReceived;
            Cancelled
        };
}
