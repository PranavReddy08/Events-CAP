using poservice as service from '../../srv/service';
annotate service.POHeader with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'PONumber',
                Value : PONumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CompanyCode',
                Value : CompanyCode,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Currency_code',
                Value : Currency_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DocumentDate',
                Value : DocumentDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DelivaryDate',
                Value : DelivaryDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PaymentTerms',
                Value : PaymentTerms,
            },
            {
                $Type : 'UI.DataField',
                Label : 'TotalPOValue',
                Value : TotalPOValue,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : Status,
            },
            {
                $Type : 'UI.DataField',
                Label : 'ApprovedBy',
                Value : ApprovedBy,
            },
            {
                $Type : 'UI.DataField',
                Label : 'ApprovedAt',
                Value : ApprovedAt,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Remarks',
                Value : Remarks,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type:'UI.ReferenceFacet',
            Target:'to_poitems/@UI.LineItem'
        }
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'PONumber',
            Value : PONumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'CompanyCode',
            Value : CompanyCode,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Currency_code',
            Value : Currency_code,
        },
        {
            $Type : 'UI.DataField',
            Label : 'DocumentDate',
            Value : DocumentDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'DelivaryDate',
            Value : DelivaryDate,
        },
    ],
);
annotate service.POItems with @(
    UI.LineItem:[
        {Value:PO_POID ,Label:'POID'},
        {Value:POItemID,Label:'ItemID'}
    ]
 ) ;


