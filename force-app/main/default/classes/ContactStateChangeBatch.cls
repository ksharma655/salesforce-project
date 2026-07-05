global class ContactStateChangeBatch implements Database.Batchable<sObject> {
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        //String query = 'SELECT Id, CreatedDate, State__c FROM Contact';
        return Database.getQueryLocator([SELECT Id, CreatedDate, State__c FROM Contact]);
    }
    
    global void execute(Database.BatchableContext bc, List<Contact> scope) {
        Date currentDate = Date.today();
        System.debug('currentDate is---->'+currentDate);
        Date afterFourteenDays = currentDate.addDays(+14);
        System.debug('afterFourteenDays is---->'+afterFourteenDays);
        Date afterSixtyDays = currentDate.addDays(+60);
        System.debug('afterSixtyDays is---->'+afterSixtyDays);
        List<Contact> conList = new List<Contact>();
        
        for (Contact contact : scope) {
            System.debug('contact scope is---->'+contact);
            Date createdDate = contact.CreatedDate.date();
            System.debug('createdDate is---->'+createdDate);
			Integer difference = createdDate.daysBetween(currentDate);

            System.debug('difference--->'+difference);
            String state = contact.State__c;
            System.debug('State is----->'+state);
            
            if (difference>=14 && difference<=59) {
                System.debug('in if');
                contact.State__c = 'Removed';
                System.debug('in if');
            } else if(difference>=60){
                System.debug('in else');
                contact.State__c = 'Expire';
                System.debug('in else');
            }            
            conList.add(contact);
            
        }
        System.debug('conList is---->'+conList);
        update conList;
    }
    
    global void finish(Database.BatchableContext bc) {
        
    }
}