@isTest
private class PartProductSyncTest {
    @isTest static void testBasicFlow() {
        Part__c p = new Part__c(Name='NewPart', Part_Number__c='NP-001', Active__c=true);
        insert p;
        Test.startTest();
        Database.executeBatch(new PartProductSync.Batch(), 100);
        Test.stopTest();
        p = [SELECT Product__c FROM Part__c WHERE Id=:p.Id];
        System.assertNotEquals(null, p.Product__c);
    }
}