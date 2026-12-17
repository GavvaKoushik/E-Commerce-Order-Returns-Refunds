@IsTest
private class ReturnEligibilityRuleTest {
    @IsTest
    static void checksQuantityAndInspection() {
        ReturnEligibilityRule quantityRule = new QuantityEligibilityRule();
        ReturnEligibilityRule inspectionRule = new InspectionEligibilityRule();

        Return_Item__c item = new Return_Item__c(
            Quantity_Returned__c = 1,
            Approved_Quantity__c = 1,
            Inspection_Outcome__c = 'Resalable'
        );

        System.assertEquals(true, quantityRule.isEligible(item));
        System.assertEquals(true, inspectionRule.isEligible(item));

        item.Approved_Quantity__c = 2;
        item.Inspection_Outcome__c = 'Rejected';

        System.assertEquals(false, quantityRule.isEligible(item));
        System.assertEquals(false, inspectionRule.isEligible(item));

        System.assertEquals(false, quantityRule.isEligible(null));
        System.assertEquals(false, inspectionRule.isEligible(null));
    }
}