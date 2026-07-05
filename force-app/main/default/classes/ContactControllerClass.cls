public with sharing class ContactControllerClass {
    @AuraEnabled(cacheable = true)
    public static List<Contact> getContact(string accId) {
        return [
            SELECT AccountId,Id,FirstName
            FROM Contact
            WHERE AccountId =: accId
        ];
    }
}