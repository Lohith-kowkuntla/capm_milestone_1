const cds = require('@sap/cds');
const { UPDATE } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(async function () {

    const s4 = await cds.connect.to('ZAPI_SALES_ORDER_SRV');

        this.on('CREATE', 'A_SalesOrder', async (req) => {
        const payload = { ...req.data };

        delete payload.SalesOrder;


        return ZAPI_SALES_ORDER_SRV.tx(req).send({
            method: 'POST',
            path: '/A_SalesOrder',
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            },
            data: payload
        });
    })


    this.on('READ', 'A_SalesOrder', async (req, next) => {
          let data = await s4.run(req.query);
        if (req.params && req.params.length) {
            const  {SalesOrder } = req.params[0];
            const local = await SELECT.from('saleorderapproval').where({ salesOrderId: SalesOrder });
    
        }
        return data;

    });



    // approval
    this.on('approval', async req => {

            const payload =  req.data ;

        delete payload.SalesOrder;

         ZAPI_SALES_ORDER_SRV.tx(req).send({
            method: 'POST',
            path: '/A_SalesOrder',
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            },
            data: payload
        });
        const data = await UPDATE('saleorderapproval')
        .set({approvalStatus:'Approved'})
        .where({salesOrderId:req.data.SalesOrder})

         req.notify('Approved');
    });

    // rejection
this.on('rejection', async req => {
        const { ID } = req.data;
        const data = await UPDATE('saleorderapproval')
        .set({approvalStatus:'Approved'})
        .where({salesOrderId:req.data.SalesOrder})

         req.notify('Rejected');

        return ;
    });
})