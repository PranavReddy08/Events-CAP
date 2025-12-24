const cds = require('@sap/cds');

module.exports = async (srv) => 
{        
    // Using CDS API      
    const Z301617_SALES_SRV = await cds.connect.to("Z301617_SALES_SRV"); 
      srv.on('READ', 'salesHeaderSet', req => Z301617_SALES_SRV.run(req.query)); 
      srv.on('READ', 'salesItemSet', req => Z301617_SALES_SRV.run(req.query)); 
}