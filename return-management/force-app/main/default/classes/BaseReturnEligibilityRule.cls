public abstract class BaseReturnEligibilityRule
    implements ReturnEligibilityRule {

    public abstract Boolean isEligible(Return_Item__c item);
}