public with sharing class ReturnRequestService {
    public static List<Return_Request__c> findByOrder(Id orderId) {
        if (orderId == null) {
            return new List<Return_Request__c>();
        }

        return [
           SELECT Id, Name, Request_Date__c, Return_Status__c,Order__c, Order__r.Order_Reference__c FROM Return_Request__c
            WHERE Order__c = :orderId
            ORDER BY Request_Date__c DESC
            LIMIT 100
        ];
    }
    public static Decimal getTotalEligibleRefund(Id orderId) {
    if (orderId == null) {
        return 0;
    }

    AggregateResult[] totals = [
        SELECT SUM(Total_Eligible_Refund__c) total
        FROM Return_Request__c
        WHERE Order__c = :orderId
    ];

    Decimal total = (Decimal) totals[0].get('total');
    return total == null ? 0 : total;
}
}