public class InspectionEligibilityRule
    extends BaseReturnEligibilityRule {

    public override Boolean isEligible(Return_Item__c item) {
        return item != null
            && item.Inspection_Outcome__c == 'Resalable';
    }
}