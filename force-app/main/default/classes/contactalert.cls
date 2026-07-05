public class contactalert implements Database.Batchable<SObject>{
    public Database.QueryLocator start(Database.BatchableContext context) {
        DateTime sixMonthsFromToday = DateTime.now().addMonths(6);
        return Database.getQueryLocator([SELECT Id,  Email FROM Contact WHERE Email != NULL LIMIT 1]);
    }

    public void execute(Database.BatchableContext context, List<Contact> contacts){
        List<Contact> contactsToUpdate = new List<Contact>();
        for (Contact contact : contacts) {
           
                sendEmailAlert(contact);
                
        }
            if (!contactsToUpdate.isEmpty()) {
                update contactsToUpdate;
            }
    }

    public void finish(Database.BatchableContext context) {
        
    }

    private static void sendEmailAlert(Contact contact) {
        
         Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
         mail.setToAddresses(new List<String>{contact.Email});
         mail.setSubject('Data Expiration Date Alert');
         mail.setPlainTextBody('Your data is expiring soon. Please take necessary actions.');
         Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{mail});
        System.debug('Email sent to contact: ' + contact.Email);
    }
}