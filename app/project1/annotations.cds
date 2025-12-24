using MyService as service from '../../srv/service';
annotate service.A_SalesOrder with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrder',
                Value : SalesOrder,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrganization',
                Value : SalesOrganization,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SoldToParty',
                Value : SoldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'TotalNetAmount',
                Value : TotalNetAmount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'TransactionCurrency',
                Value : TransactionCurrency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesDocApprovalStatus',
                Value : SalesDocApprovalStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrderApprovalReason',
                Value : SalesOrderApprovalReason,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CreationDate',
                Value : CreationDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CreatedByUser',
                Value : CreatedByUser,
            },
            {
                $Type : 'UI.DataField',
                Label : 'LastChangeDate',
                Value : LastChangeDate,
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action: 'MyService.approval',
                Label : 'Accept',
                Inline: true
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action: 'MyService.rejection',
                Label : 'Reject',
                Inline: true
            }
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
            $Type : 'UI.ReferenceFacet',
            Label : 'approval Status',
            ID : 'approvalStatus',
            Target : '@UI.FieldGroup#approvalStatus',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrder',
            Value : SalesOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrganization',
            Value : SalesOrganization,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SoldToParty',
            Value : SoldToParty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'TotalNetAmount',
            Value : TotalNetAmount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'TransactionCurrency',
            Value : TransactionCurrency,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MyService.approval',
            Label : 'approval',
            Inline : true,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MyService.rejection',
            Label : 'rejection',
            Inline : true,
        },
    ],
    UI.FieldGroup #approvalStatus : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : to_approval.approvalStatus,
                Label : 'approvalStatus',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.approverComment,
                Label : 'approverComment',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.createdAt,
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.createdBy,
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.currency,
                Label : 'currency',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.modifiedAt,
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.modifiedBy,
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.netValue,
                Label : 'netValue',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.salesOrderId,
                Label : 'salesOrderId',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.soldToParty,
                Label : 'soldToParty',
            },
            {
                $Type : 'UI.DataField',
                Value : to_approval.salesOrg,
                Label : 'salesOrg',
            },
        ],
    },
);

