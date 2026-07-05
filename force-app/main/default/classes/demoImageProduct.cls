public with sharing class demoImageProduct {
    @AuraEnabled
    public static ContentVersion getFiles() {
        ContentDocumentLink link = [SELECT Id,LinkedEntityId,ContentDocumentId FROM ContentDocumentLink WHERE LinkedEntityId = '01t5g000009vEeYAAU' WITH SECURITY_ENFORCED];
        ContentVersion version = [SELECT Id,ContentUrl,ContentDocumentId FROM ContentVersion WHERE ContentDocumentId = :link.ContentDocumentId WITH SECURITY_ENFORCED];
        return version;
    }
}