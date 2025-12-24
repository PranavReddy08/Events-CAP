sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/POHeaderList",
	"project1/test/integration/pages/POHeaderObjectPage",
	"project1/test/integration/pages/POItemsObjectPage"
], function (JourneyRunner, POHeaderList, POHeaderObjectPage, POItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onThePOHeaderList: POHeaderList,
			onThePOHeaderObjectPage: POHeaderObjectPage,
			onThePOItemsObjectPage: POItemsObjectPage
        },
        async: true
    });

    return runner;
});

