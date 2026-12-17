@IsTest
private class ReturnItemValidatorTest {

    @IsTest
    static void validQuantityIsAccepted() {
        Return_Request__c request = new Return_Request__c(
            Request_Date__c = Date.today()
        );
        insert request;

        Return_Item__c item = new Return_Item__c(
            Return_Request__c = request.Id,
            Product_Name__c = 'Test headphones',
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 1,
            Unit_Price__c = 100
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(item, false);
        Test.stopTest();

        System.assert(result.isSuccess(), 'A valid item should save.');
    }

    @IsTest
    static void excessiveQuantityIsRejected() {
        Return_Request__c request = new Return_Request__c(
            Request_Date__c = Date.today()
        );
        insert request;

        Return_Item__c item = new Return_Item__c(
            Return_Request__c = request.Id,
            Product_Name__c = 'Test headphones',
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 2,
            Unit_Price__c = 100
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(item, false);
        Test.stopTest();

        System.assertEquals(false, result.isSuccess(),
            'An excessive approved quantity must be rejected.');
        System.assert(
            result.getErrors()[0].getMessage().contains(
                'Approved quantity cannot exceed quantity returned.'
            ),
            'The expected validation message should appear.'
        );
        }

    @IsTest
    static void bulkItemsAreValidated() {
        Return_Request__c request = new Return_Request__c(
            Request_Date__c = Date.today()
        );
        insert request;

        List<Return_Item__c> items = new List<Return_Item__c>();

        for (Integer i = 0; i < 200; i++) {
            items.add(new Return_Item__c(
                Return_Request__c = request.Id,
                Product_Name__c = 'Test item ' + i,
                Quantity_Returned__c = 1,
                Approved_Quantity__c = 1,
                Unit_Price__c = 100
            ));
        }

        Test.startTest();
        insert items;
        Test.stopTest();

        System.assertEquals(
            200, items.size(), 'All 200 items should save.'
        );
    }
    @IsTest
static void bulkUpdateRejectsInvalidQuantity() {
    Return_Request__c request = new Return_Request__c(
        Request_Date__c = Date.today()
    );
    insert request;

    List<Return_Item__c> items = new List<Return_Item__c>();

    for (Integer i = 0; i < 200; i++) {
        items.add(new Return_Item__c(
            Return_Request__c = request.Id,
            Product_Name__c = 'Update test item ' + i,
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 1,
            Unit_Price__c = 100
        ));
    }
    insert items;

    // One item is invalid; the other 199 remain valid.
   List<Return_Item__c> updates = new List<Return_Item__c>();

for (Integer i = 0; i < items.size(); i++) {
    updates.add(new Return_Item__c(
        Id = items[i].Id,
        Approved_Quantity__c = (i == 0 ? 2 : 1)
    ));
}

Test.startTest();
Database.SaveResult[] results = Database.update(updates, false);
Test.stopTest();

    System.assertEquals(false, results[0].isSuccess(),
        'The invalid item must be rejected.');

    for (Integer i = 1; i < results.size(); i++) {
    if (!results[i].isSuccess()) {
        System.assert(
            false,
            'Item ' + i + ' failed: ' +
            results[i].getErrors()[0].getMessage()
        );
    }
}
}
    @IsTest
static void validatesAsAnotherUser() {
    Profile profile = [
        SELECT Id
        FROM Profile
        WHERE Id = :UserInfo.getProfileId()
    ];

    User testUser = new User(
        Alias = 'treturn',
        Email = 'test.return@example.com',
        EmailEncodingKey = 'UTF-8',
        LastName = 'Return Test',
        LanguageLocaleKey = 'en_US',
        LocaleSidKey = 'en_US',
        ProfileId = profile.Id,
        TimeZoneSidKey = 'America/Los_Angeles',
        Username = 'return.test.' + DateTime.now().getTime() + '@example.com'
    );

    insert testUser;

    System.runAs(testUser) {
        Return_Request__c request = new Return_Request__c(
            Request_Date__c = Date.today()
        );
        insert request;

        Return_Item__c item = new Return_Item__c(
            Return_Request__c = request.Id,
            Product_Name__c = 'RunAs test item',
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 2,
            Unit_Price__c = 100
        );

        Database.SaveResult result = Database.insert(item, false);

        System.assertEquals(false, result.isSuccess(),
            'The invalid quantity must be rejected for this user.');
    }
}
}