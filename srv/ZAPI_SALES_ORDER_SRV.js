// const cds = require('@sap/cds');

// module.exports = async (srv) => {
//   // Using CDS API      
//   const ZAPI_SALES_ORDER_SRV = await cds.connect.to("ZAPI_SALES_ORDER_SRV");
//   srv.on('READ', 'A_SalesOrder', req => ZAPI_SALES_ORDER_SRV.run(req.query));

//   // Action: approval
//   // srv.on('approval', async req => {
//   //   const { ID } = req.data;
//   //   console.log('Approved ID:', ID);
//     req.notify('Approved');
//   //   return {};   // must return something
//   // });

//   // Action: rejection
//   // srv.on('rejection', async req => {
//   //   const { ID } = req.data;
//   //   console.log('Rejected ID:', ID);
//   //   req.notify('Rejected');
//   //   return {};
//   // });
// }