using Z301617_SALES_SRV from './external/Z301617_SALES_SRV.cds';

service Z301617_SALES_SRVSampleService {
    @readonly
    entity salesHeaderSet as projection on Z301617_SALES_SRV.salesHeaderSet
    {        key Vbeln, Erdat, Ernam, Netwr, Waerk     }    
;
    @readonly
    entity salesItemSet as projection on Z301617_SALES_SRV.salesItemSet
    {        key Vbeln, Posnr, Werks, Matkl     }    
;
}