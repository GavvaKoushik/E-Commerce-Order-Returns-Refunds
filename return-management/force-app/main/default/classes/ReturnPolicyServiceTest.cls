@IsTest
private class ReturnPolicyServiceTest {
    @IsTest
    static void readsStandardPolicyThreshold() {
        Decimal threshold =
            ReturnPolicyService.getApprovalThreshold();

        System.assertEquals(
            5000,
            threshold,
            'The Standard Policy threshold should be 5000.'
        );
    }

    @IsTest
    static void rejectsMissingPolicy() {
        Boolean exceptionThrown = false;

        try {
            ReturnPolicyService.readThreshold(null);
        } catch (ReturnPolicyService.PolicyConfigurationException e) {
            exceptionThrown = true;
            System.assert(
                e.getMessage().contains('not configured'),
                'The error should explain the missing configuration.'
            );
        }

        System.assertEquals(
            true,
            exceptionThrown,
            'A missing policy must raise a configuration error.'
        );
    }
}