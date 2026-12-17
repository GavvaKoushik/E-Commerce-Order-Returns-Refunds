@IsTest
private class ReturnFollowUpQueueableTest {
    @IsTest
    static void createsFollowUpTask() {
        Return_Request__c request = new Return_Request__c(
            Request_Date__c = Date.today()
        );
        insert request;

        Test.startTest();
        System.enqueueJob(new ReturnFollowUpQueueable(
            new Set<Id>{ request.Id },
            UserInfo.getUserId()
        ));
        Test.stopTest();

        List<Task> tasks = [
            SELECT Subject, WhatId, OwnerId
            FROM Task
            WHERE WhatId = :request.Id
        ];

        System.assertEquals(1, tasks.size(),
            'One follow-up task should be created.');
        System.assertEquals('Follow up on return request', tasks[0].Subject);
        System.assertEquals(UserInfo.getUserId(), tasks[0].OwnerId);
    }
}