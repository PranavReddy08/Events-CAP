using ust.po from '../db/schema';

service poservice{
    @odata.draft.enabled: true
    @restrict:[{grant:'*',to:'Admin'}]
    entity POHeader as projection on po.POHeader;
    @restrict:[{grant:'READ',to:'Viewer'},
                {grant:'*',to:'Admin'}]
    entity POItems  as projection on po.POItems;
}
