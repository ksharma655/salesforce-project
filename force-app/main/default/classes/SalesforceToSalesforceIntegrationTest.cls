@IsTest
public with sharing class SalesforceToSalesforceIntegrationTest {
    @isTest
    public static void testFetchFiles() {
        Test.setMock(HttpCalloutMock.class, new SalesforceToSalesforceIntegrationMock());
        Test.startTest();
            String result = SalesforceToSalesforceIntegration.getFiles();
        Test.stopTest();
        List<Object> resList = (List<Object>)JSON.deserializeUntyped(result);
        Map<String, Object> m = (Map<String, Object>)resList[0];
        System.assertEquals('503953209019876', (String)m.get('Id'), 'Id should have been equal');
    }
    
    @isTest
    public static void testUploadFile() {
        Test.setMock(HttpCalloutMock.class, new SalesforceToSalesforceIntegrationMock());
        Test.startTest();
            String result = SalesforceToSalesforceIntegration.uploadFile('karan', 'HelloWorld');
        Test.stopTest();
        Map<String, Object> m = (Map<String, Object>)JSON.deserializeUntyped(result);
        System.assertEquals('hello.txt', (String)m.get('Title'), 'The file name should be equal');
    }

}