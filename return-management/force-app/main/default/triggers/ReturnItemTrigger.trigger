trigger ReturnItemTrigger on Return_Item__c (
    before insert,
    before update
) {
    Return_Policy__mdt policy =
        Return_Policy__mdt.getInstance('Standard_Policy');

    // Keep validation on if the policy record is missing.
    if (policy == null || policy.Enable_Quantity_Validation__c) {
        ReturnItemValidator.validate(Trigger.new);
    }
}