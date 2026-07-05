trigger CreateAccountRecordTrigger on Contact (after insert) {
    List<Account> accountsToInsert = new List<Account>();
    
    for (Contact contact : Trigger.new) {
        Account newAccount = new Account();
        newAccount.Name = 'New Account'; // Set the desired name for the new Account record
        newAccount.Date_Field__c = System.today().addDays(2);
        // Replace 'Date_Field__c' with the actual API name of the date field on the Account object
        
        accountsToInsert.add(newAccount);
    }
    
    if (!accountsToInsert.isEmpty()) {
        insert accountsToInsert;
    }
}