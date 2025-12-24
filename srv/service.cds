using {saleorderapp.db as db} from '../db/schema';
using ZAPI_SALES_ORDER_SRV from './external/ZAPI_SALES_ORDER_SRV.cds';

service MyService  @(requires: 'authenticated-user'){

    entity A_SalesOrder as

        projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder {
            key SalesOrder,
                SalesOrganization,
                SoldToParty,
                TotalNetAmount,
                TransactionCurrency,
                SalesDocApprovalStatus,
                SalesOrderApprovalReason,
                CreationDate,
                CreatedByUser,
                LastChangeDate,
                to_approval : Association to saleorderapproval on to_approval.salesOrderId = SalesOrder
        }
    actions {
        @restrict: [{
            grant: 'EXECUTE',
            to   : 'Manager'
        }]
        action approval(SalesOrder: String)  returns A_SalesOrder;

        @restrict: [{
            grant: 'EXECUTE',
            to   : 'Manager'
        }]
        action rejection(SalesOrder: String) returns  A_SalesOrder;
    }

    
    entity saleorderapproval as projection on db.saleorderapproval;

};



