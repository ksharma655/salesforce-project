global class BatchContactAssignment implements Database.Batchable<sObject>, Database.stateful {
    
    global List<Contact> updateContact = new List<Contact>();
    global String csvStringContact = '';
    global Static List<String> displayfieldString = new List<String>{'LastName','BatchAssignment__c','ShowDate__c','ShowDateAndTime__c','TextAreaWithComma__c','Status__c'};
        
        global Database.QueryLocator Start(Database.BatchableContext bc){
            return Database.getQueryLocator([SELECT Id,LastName,BatchAssignment__c, ShowDate__c, ShowDateAndTime__c,TextAreaWithComma__c,Status__c FROM Contact WHERE CreatedDate = yesterday]);
        }
    
    global void execute(Database.BatchableContext bc, List<Contact> conList){
        System.debug('conList---->'+conList);
        csvStringContact += 'BatchAssignment '+','+'ShowDate '+','+'ShowDateAndTime '+','+'TextAreaWithComma__c'+'\n';
        for(Contact con : conList){
            csvStringContact += con.BatchAssignment__c+','+ con.ShowDate__c+','+con.ShowDateAndTime__c+','+con.TextAreaWithComma__c + '\n';
            con.Status__c = 'Ready for approval';
            updateContact.add(con);
        }
        System.debug('updateContact----->'+updateContact);
        update updateContact;
    }
    
    global void finish(Database.BatchableContext bc){
        
        Messaging.EmailFileAttachment csvAttc = new Messaging.EmailFileAttachment();
        Blob csvBlob = Blob.valueOf(csvStringContact);
        
        string csvname= 'Contact.csv';
        csvAttc.setFileName(csvname);
        csvAttc.setBody(csvBlob);
        Messaging.SingleEmailMessage email =new Messaging.SingleEmailMessage();
        List<string> toAddresses = new List<string> {'karan.sharma@briskminds.com'};
            String subject ='Contact CSV';
        email.setSubject(subject);
        email.setToAddresses( toAddresses );
        email.setPlainTextBody('Contact CSV ');
        email.setFileAttachments(new Messaging.EmailFileAttachment[]{csvAttc});
        Messaging.SendEmailResult[] r = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});      
    }     
}