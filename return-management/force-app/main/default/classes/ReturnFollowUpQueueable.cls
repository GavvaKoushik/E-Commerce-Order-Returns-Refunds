public with sharing class ReturnFollowUpQueueable implements Queueable {
    private Set<Id> requestIds;
    private Id assigneeId;

    public ReturnFollowUpQueueable(Set<Id> requestIds, Id assigneeId) {
        this.requestIds = requestIds;
        this.assigneeId = assigneeId;
    }

    public void execute(QueueableContext context) {
        if (requestIds == null || requestIds.isEmpty() ||
            assigneeId == null) {
            return;
        }

        List<Task> tasks = new List<Task>();

        for (Return_Request__c request : [
            SELECT Id
            FROM Return_Request__c
            WHERE Id IN :requestIds
        ]) {
            tasks.add(new Task(
                Subject = 'Follow up on return request',
                Status = 'Not Started',
                Priority = 'Normal',
                WhatId = request.Id,
                OwnerId = assigneeId
            ));
        }

        if (!tasks.isEmpty()) {
            insert tasks;
        }
    }
}