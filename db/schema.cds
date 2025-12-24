using { managed,cuid } from '@sap/cds/common';

namespace saleorderapp.db;

entity saleorderapproval : cuid,managed {
    key salesOrderId: String;
    salesOrg:String default '123432';
    soldToParty:String;
    netValue:Decimal;
    currency:String(3);

    @assert.enum

    approvalStatus: String enum{
        Pending;
        Approved;
        Rejected
    }

    approverComment:String;

    
}

