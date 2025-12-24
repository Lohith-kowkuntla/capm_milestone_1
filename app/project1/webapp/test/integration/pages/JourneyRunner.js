sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/A_SalesOrderList",
	"project1/test/integration/pages/A_SalesOrderObjectPage"
], function (JourneyRunner, A_SalesOrderList, A_SalesOrderObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheA_SalesOrderList: A_SalesOrderList,
			onTheA_SalesOrderObjectPage: A_SalesOrderObjectPage
        },
        async: true
    });

    return runner;
});

