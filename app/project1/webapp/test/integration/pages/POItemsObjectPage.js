sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'project1',
            componentId: 'POItemsObjectPage',
            contextPath: '/POHeader/to_poitems'
        },
        CustomPageDefinitions
    );
});