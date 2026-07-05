trigger ContactStateChange on Contact (before insert) {
	
}
/*global class ContactStatusBatch implements Database.Batchable<sObject>, Schedulable {
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        Date currentDate = Date.today();
        Date fourteenDaysAgo = currentDate.addDays(-14);
        Date sixtyDaysAgo = currentDate.addDays(-60);
        
        String query = 'SELECT Id, CreatedDate, State__c FROM Contact WHERE CreatedDate <= :currentDate';
        
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext bc, List<Contact> scope) {
        List<Contact> contactsToUpdate = new List<Contact>();
        
        for (Contact contact : scope) {
            Date createdDate = contact.CreatedDate.date();
            String state = contact.State__c;
            
            if (state != 'Expired' && state != 'Removed') {
                if (createdDate <= fourteenDaysAgo) {
                    contact.State__c = 'Expired';
                } else if (createdDate <= sixtyDaysAgo) {
                    contact.State__c = 'Removed';
                }
                
                contactsToUpdate.add(contact);
            }
        }
        
        update contactsToUpdate;
    }
    
    global void finish(Database.BatchableContext bc) {
        // This method is empty as there is no specific post-processing required
    }
    
    global void execute(SchedulableContext sc) {
        ContactStatusBatch batch = new ContactStatusBatch();
        Database.executeBatch(batch);
    }
}*/


/*global class UpdateContactStateBatch implements Database.Batchable<SObject> {
    
    global Database.QueryLocator start(Database.BatchableContext BC) {
        // Query for Contact records created 14 days ago and whose State is not "Removed"
        Date cutoffDate14 = System.today().addDays(-14);
        return Database.getQueryLocator([
            SELECT Id
            FROM Contact
            WHERE CreatedDate <= :cutoffDate14 AND State__c != 'Removed'
        ]);
    }

    global void execute(Database.BatchableContext BC, List<Contact> scope) {
        List<Contact> contactsToUpdate = new List<Contact>();
        
        for (Contact contact : scope) {
            // Calculate the number of days since Contact creation
            Integer daysSinceCreation = Date.today().daysBetween(contact.CreatedDate);
            
            if (daysSinceCreation >= 14 && daysSinceCreation < 60) {
                // Update State to "Expire"
                contact.State__c = 'Expire';
                contactsToUpdate.add(contact);
            } else if (daysSinceCreation >= 60) {
                // Update State to "Removed"
                contact.State__c = 'Removed';
                contactsToUpdate.add(contact);
            }
        }
        
        // Update the modified contacts
        if (!contactsToUpdate.isEmpty()) {
            update contactsToUpdate;
        }
    }

    global void finish(Database.BatchableContext BC) {
        // You can add any post-processing logic here
    }

Datetime jobStart = Datetime.now().addMinutes(5);  // Schedule the job to start in 5 minutes
String cronExpression = '0 0 0 1/1 * ? *';  // Cron expression for daily execution at midnight

System.schedule('UpdateContactStateBatch Job', cronExpression, new UpdateContactStateBatch());

}*/