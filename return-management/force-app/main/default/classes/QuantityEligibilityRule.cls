public class QuantityEligibilityRule
    extends BaseReturnEligibilityRule {

    public override Boolean isEligible(Return_Item__c item) {
        return item != null
            && item.Quantity_Returned__c != null
            && item.Approved_Quantity__c != null
            && item.Quantity_Returned__c > 0
            && item.Approved_Quantity__c >= 0
            && item.Approved_Quantity__c <= item.Quantity_Returned__c;
    }
}