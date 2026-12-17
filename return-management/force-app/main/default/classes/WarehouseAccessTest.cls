@IsTest
private class WarehouseAccessTest {
    @IsTest
    static void warehouseCanInspectButCannotEditUnitPrice() {
        User warehouse = [SELECT Id FROM User WHERE Username = 'test.warehouse.koushik.20261215@example.com' LIMIT 1];
        System.runAs(warehouse) {
            System.assert(Schema.sObjectType.Return_Item__c.fields.Unit_Price__c.isAccessible(), 'Warehouse must be able to read unit price.');
            System.assertEquals(false, Schema.sObjectType.Return_Item__c.fields.Unit_Price__c.isUpdateable(), 'Warehouse must not be able to edit unit price.');
            System.assert(Schema.sObjectType.Return_Item__c.fields.Inspection_Outcome__c.isUpdateable(), 'Warehouse must be able to record inspection results.');
            System.assert(Schema.sObjectType.Return_Item__c.fields.Inspection_Notes__c.isUpdateable(), 'Warehouse must be able to record inspection notes.');
        }
    }

    @IsTest
    static void warehouseUpdatesInspectionButNotPrice() {
        User warehouse = [SELECT Id FROM User WHERE Username = 'test.warehouse.koushik.20261215@example.com' LIMIT 1];
        Group queue = [SELECT Id FROM Group WHERE DeveloperName = 'Returns_Operations_Queue' AND Type = 'Queue' LIMIT 1];
        Return_Request__c request = new Return_Request__c(OwnerId = queue.Id, Request_Date__c = Date.today());
        insert request;
        Return_Item__c item = new Return_Item__c(Return_Request__c = request.Id, Product_Name__c = 'Access test', Quantity_Returned__c = 1, Approved_Quantity__c = 1, Unit_Price__c = 100);
        insert item;
        System.runAs(warehouse) {
            Database.SaveResult inspection = Database.update(new Return_Item__c(Id = item.Id, Inspection_Notes__c = 'Checked'), false, AccessLevel.USER_MODE);
            System.assert(inspection.isSuccess(), 'Warehouse should be able to update inspection notes: ' + (inspection.isSuccess() ? '' : inspection.getErrors()[0].getMessage()));
            Database.SaveResult price = Database.update(new Return_Item__c(Id = item.Id, Unit_Price__c = 200), false, AccessLevel.USER_MODE);
            System.assertEquals(false, price.isSuccess(), 'Warehouse must not update unit price.');
            System.assert(price.getErrors()[0].getMessage().contains('Unit_Price__c'), 'Unit price access should cause the failure: ' + price.getErrors()[0].getMessage());
        }
    }
}
