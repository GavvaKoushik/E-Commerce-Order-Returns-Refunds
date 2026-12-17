public class ReturnItemValidator {
    public static void validate(List<Return_Item__c> items) {
        for (Return_Item__c item : items) {
            if (item.Approved_Quantity__c != null &&
                item.Quantity_Returned__c != null &&
                item.Approved_Quantity__c > item.Quantity_Returned__c) {

                item.addError(
                    'Approved quantity cannot exceed quantity returned.'
                );
            }
        }
    }
}