public class ContactTriggerAllHandlerClass {
    
    public static void afterInsertTest(List<Contact> conList) {
        Set<Id> accountIds = new Set<Id>();
        for(Contact con : conList) {
        accountIds.add(con.AccountId);
    }
    List<Account> accList = [SELECT Id, Male_Count__c, Female_Count__c, (SELECT Id, Gender__c FROM Contacts) FROM Account WHERE Id IN :accountIds];
    for(Account acc : accList) {
        Integer maleCount = 0;
        Integer femaleCount = 0;
        for(Contact con : acc.Contacts) {
            if(con.Gender__c == 'Males') {
                maleCount++;
            }
            else if(con.Gender__c == 'Females') {
                femaleCount++;
            }
        }
        acc.Male_Count__c = maleCount;
        acc.Female_Count__c = femaleCount;
    }
    update accList;
}
        /*Set<Id> maleAccountIds = new Set<Id>();
        Set<Id> femaleAccountIds = new Set<Id>();

    for (Contact contact : conList) {
        
        if (contact.AccountId != null) {
        
            String gender = contact.Gender__c;

            if (gender == 'Males') {
                maleAccountIds.add(contact.AccountId);
            } else if (gender == 'Females') {
                femaleAccountIds.add(contact.AccountId);
            }
        }
    }


    List<Account> relatedAccounts = [SELECT Id, (SELECT Id, Gender__c FROM Contacts WHERE Gender__c IN ('Males', 'Females')) FROM Account WHERE Id IN :maleAccountIds OR Id IN :femaleAccountIds];

    for (Account account : relatedAccounts) {
        Integer maleCount = 0;
        Integer femaleCount = 0;

        for (Contact contact : account.Contacts) {
            String gender = contact.Gender__c;

            if (gender == 'Males') {
                maleCount++;
            } else if (gender == 'Females') {
                femaleCount++;
            }
        }

        account.Male_Count__c = maleCount;
        account.Female_Count__c = femaleCount;
    }

    update relatedAccounts;
 }*/

    /*-------Checkbox IsPrimary Checked on Update the Record------*/

    public static void afterInsertCheckboxTest(List<Contact> contList){
        Set<Id> checkedContactId = new Set<Id>();

        for(Contact newContact : contList){
            if(newContact.IsPrimary__c){
                checkedContactId.add(newContact.Id);
            }
        }

        if(!checkedContactId.isEmpty()){
            List<Contact> uncheckedCheckBox = [SELECT Id, IsPrimary__c FROM Contact WHERE Id NOT IN : checkedContactId AND IsPrimary__c = true];

            for(Contact uncheckedContact : uncheckedCheckBox){
                uncheckedContact.IsPrimary__c = false;
            }
            Database.update(uncheckedCheckBox, false);
        }
    }
    public static void afterUpdateCheckboxCheck (List<Contact> contList){
        Set<Id> checkedContactIds = new Set<Id>();
    
    // Collect the Ids of the checked contacts
        for (Contact contact : contList) {
            if (contact.IsPrimary__c) {
            checkedContactIds.add(contact.Id);
            }
        }
    
        if (!checkedContactIds.isEmpty()) {
        // Update the checkbox field for other contacts where it is checked
            List<Contact> contactsToUpdate = [SELECT Id, IsPrimary__c FROM Contact WHERE Id != :Trigger.newMap.keySet() AND Id NOT IN :checkedContactIds AND IsPrimary__c = true];
        
            for (Contact contactToUpdate : contactsToUpdate) {
                contactToUpdate.IsPrimary__c = false;
            }
        
             Database.update(contactsToUpdate, false);
        }
    }
}