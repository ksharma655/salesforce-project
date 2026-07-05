@IsTest
private with sharing class clientSidePaginationTestClass {
    @IsTest
    static void testFetchObjects(){
        
        Test.startTest();
        List<ClientSidePaginationController.ResponseWrapper> objectList = ClientSidePaginationController.fetchObjects();
        Test.stopTest();
        System.assertEquals(true, objectList.size() != 0, 'Object List should not be zero');
    }

    @isTest
    private static void testFetchFields() {
        Test.startTest();
            List<ClientSidePaginationController.ResponseWrapper> fieldList = ClientSidePaginationController.fetchFields('Account');
        Test.stopTest();
        System.assertEquals(true, fieldList.size() != 0, 'Field List should not be zero');
    }

    @isTest
    private static void testFetchRecords() {
        Account acc = new Account(Name='Test Account');
        insert acc;
        Test.startTest();
            List<SObject> records = ClientSidePaginationController.fetchRecords('Account', new List<String>{'Id', 'Name'});
        Test.stopTest();
        System.assertEquals(true, records.size() != 0, 'record List should not be zero');
    }

    @isTest
    private static void testFetchRecordsWithoutSObjectName() {
        Account acc = new Account(Name='Test Account');
        insert acc;
        Test.startTest();
            List<SObject> records = ClientSidePaginationController.fetchRecords('', new List<String>{'Id', 'Name'});
        Test.stopTest();
        System.assertEquals(true, records == null, 'record List should be null');
    }
}