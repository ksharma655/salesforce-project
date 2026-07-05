global class caseSchedularController implements Database.Batchable<sObject>,Schedulable {
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Id, CaseNumber, Status, Subject FROM Case WHERE Status = 'Open']);
    }
    global void execute(Database.BatchableContext bc, List<sObject> scope) {
        String csvHeader = 'Case ID, Case Number, Status, Subject\n';
        String csvData = '';
        for (Case c : (List<Case>)scope) {
            csvData += c.Id + ',' + c.CaseNumber + ',' + c.Status + ',' + c.Subject + '\n';
        }
        String csvContent = csvHeader + csvData;
        System.debug('my csv content is-->'+csvContent);
        Messaging.EmailFileAttachment attachment = new Messaging.EmailFileAttachment();
        EmailTemplate emailTemplate = [select Id, Subject, Markup from EmailTemplate where DeveloperName = 'OpenCasesEmailTemplate' LIMIT 1];
        System.debug('email template is-->'+emailTemplate);
        attachment.setFileName('Open_Cases.csv');
        attachment.setBody(Blob.valueOf(csvContent));
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.setToAddresses(new List<String>{'karan.sharma@briskminds.com'});
        //message.setSubject('Open Cases Report');
        //message.setPlainTextBody('Please find attached the Open Cases Report.');
        message.setSaveAsActivity(false);
        message.setTemplateId(emailTemplate.Id);
        message.setTargetObjectId('0035g00000la0KMAAY');
        message.setWhatId(scope.get(0).Id);
        message.setFileAttachments(new List<Messaging.EmailFileAttachment>{attachment});
    
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{message});
    }
    global void finish(Database.BatchableContext bc) {
        System.debug('Finish method is called');
    }
    global void execute(SchedulableContext sc){
        caseSchedularController batch = new caseSchedularController();
        //String schedule = '0 0 0 * * ?'; // runs every day at midnight
        Database.executeBatch(batch);
        
    }
}