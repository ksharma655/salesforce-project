global class ContactEmailSendNotificationCreation implements Database.Batchable<sObject>{
	Map<Id, Contact>IdContactmapBatch = new Map<Id, Contact>();
    
    global ContactEmailSendNotificationCreation(Map<Id, Contact>IdContactmap){
        IdContactmapBatch = IdContactmap;
    }
    global database.Querylocator start(Database.BatchableContext BC){
       return database.getQuerylocator([SELECT Id,name,email FROM Contact WHERE Id IN :IdContactmapBatch.keyset()]); 
    }
    global void execute(Database.batchableContext BC, List<Contact> Scope){
        for(Contact cont : Scope){
            System.debug('cont--->>'+cont);
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            email.setToAddresses(new String[]{cont.email});
            email.setSubject('Welcome Contact');
            email.setPlainTextBody('Welcome your contact is created successfully');
            Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});
        }
    }
    global void finish(Database.batchableContext BC){
        
    }
}