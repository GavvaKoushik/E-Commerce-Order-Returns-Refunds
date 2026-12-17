@IsTest
private class ReturnRequestServiceTest {

    @IsTest
    static void findsRequestsAndCalculatesTotal() {
        Order__c orderRecord = new Order__c(
            Order_Date__c = Date.today()
        );
        insert orderRecord;

        Return_Request__c request = new Return_Request__c(
            Order__c = orderRecord.Id,
            Request_Date__c = Date.today()
        );
        insert request;

        insert new Return_Item__c(
            Return_Request__c = request.Id,
            Product_Name__c = 'Test item',
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 1,
            Unit_Price__c = 100,
            Inspection_Outcome__c = 'Resalable'
        );

        Test.startTest();

        List<Return_Request__c> results =
            ReturnRequestService.findByOrder(orderRecord.Id);

        Decimal total =
            ReturnRequestService.getTotalEligibleRefund(orderRecord.Id);

        Test.stopTest();

        System.assertEquals(
            1,
            results.size(),
            'The order should have one return request.'
        );

        System.assertEquals(request.Id, results[0].Id);

        System.assertEquals(
            100,
            total,
            'The total should include the eligible item refund.'
        );

        System.assertEquals(
            0,
            ReturnRequestService.findByOrder(null).size()
        );

        System.assertEquals(
            0,
            ReturnRequestService.getTotalEligibleRefund(null)
        );
    }
}