public with sharing class ReturnPolicyService {
    public static Decimal getApprovalThreshold() {
        Return_Policy__mdt policy =
            Return_Policy__mdt.getInstance('Standard_Policy');

        return readThreshold(policy);
    }

    @TestVisible
    private static Decimal readThreshold(Return_Policy__mdt policy) {
        if (policy == null || policy.Approval_Threshold__c == null) {
            throw new PolicyConfigurationException(
                'The standard return policy threshold is not configured.'
            );
        }

        return policy.Approval_Threshold__c;
    }

    public class PolicyConfigurationException extends Exception {}
}