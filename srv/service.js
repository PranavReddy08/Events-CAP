const cds = require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(function () {

    const { POHeader, POItems } = this.entities;
    console.log(POHeader)
    if (POHeader) {
        this.before(['CREATE'], POHeader, async req => {
            console.log("Running")
            const regex = /^PO-\d{4}$/;
            const ID = req.data.PONumber;
            if (!regex.test(ID)) {
                req.error(400, 'PO Number should be in this format PO- followed by 4 digits')
            }

            if (!req.data.Currency_code) {
                req.data.Currency_code = 'INR'
            }
            if (!req.data.CompanyCode){
                req.error(400,'Comapany Code is mandatory')
            }
            const today = new Date();
            const Delivary = req.data.DelivaryDate;
            const ddate = new Date(Delivary);
            if (ddate<today){
                req.error(400,'Cannot be delivered before Docuemnt Date')
            }
        })
        this.on(['CREATE'], POHeader,  (req,next) => {
            const total = req.data.TotalPOValue;
            console.log(req.data.TotalPOValue);
            const threshold = 1000000;
            if (total < threshold) {
                req.data.ApprovedBy = 'N/A';
                req.data.Status = 'Approved';
                req.notify("Approval not required" + req.data.ApprovedBy)

            }
            else {
                req.data.Status = "Submitted"
                req.notify('Submitted for Approval')
            }
            return next()
        })
    }
    this.on('UPDATE',POHeader,async req=>{
        const status = req.data.Status;
        if (status == "Approved"){
            req.error(400,'PO cannot be modified it is already approved')
        }
        else{
            req.notify("Modified Sucessfully")
        }
    })

    this.before('CREATE', POItems, async (req) => {
        const Quantity = req.data.Quantity;
        const net = req.data.NetPrice;
        if (Quantity <= 0) {
            req.error(400, 'Quantity Must be Greater that 0')
        }
        if (net <= 0) {
            req.error(400, 'Net Price should not be negative')
        }
        if (!req.data.Status) {
            req.data.Status = "Open";
        }
    })

    this.after('CREATE', POHeader, (data) => {
        const vendor = data.CompanyCode;
        console.log(vendor)
        if (data.Status === 'Submitted') {
            console.log(`${vendor} You are our start Customer Please wait Patiently Your PO is sent for Approval `)
        }
    })

    this.before('DELETE', POHeader, async req => {
        const ID = req.data.POID;
        const obj = await SELECT.one.from(POHeader).columns('Status').where({ POID: ID })
        const stat = obj.Status
        // console.log(stat)
        console.log(stat)
        if (stat == 'Rejected') {
            req.notify("Deletion Successful")
            

        }
        else {
            req.error(400, 'Cannot delete the PO it is already Approved or Submitted')
        }
        // console.log(obj)
    })
})