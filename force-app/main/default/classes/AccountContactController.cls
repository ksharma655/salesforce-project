public with sharing class AccountContactController {
    @AuraEnabled
    public static Id createAccountWithContact(String accountData) {
        System.debug('Received accountData: ' + accountData);

        if (String.isEmpty(accountData)) {
            throw new AuraHandledException('Account data is required.');
        }

        try {
            // Deserialize JSON
            Map<String, Object> accountMap = (Map<String, Object>) JSON.deserializeUntyped(accountData);
            System.debug('Deserialized accountMap: ' + accountMap);

            // Validate Name field
            if (!accountMap.containsKey('Name') || String.isEmpty((String) accountMap.get('Name'))) {
                throw new AuraHandledException('Account Name is required.');
            }

            // Create Account
            Account acc = new Account();
            acc.Name = (String) accountMap.get('Name');
            acc.Phone = (String) accountMap.get('Phone');
            insert acc;

            // Create Contact
            Contact con = new Contact();
            con.FirstName = 'Default';
            con.LastName = acc.Name;
            con.Email = 'default@example.com';
            con.AccountId = acc.Id;
            insert con;

            return acc.Id;
        } catch (Exception e) {
            throw new AuraHandledException('Error creating Account and Contact: ' + e.getMessage());
        }
    }
}