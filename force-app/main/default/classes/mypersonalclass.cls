public class mypersonalclass {

}
/*public class BatchForContact implements Database.Batchable<sObject>,Database.Stateful{
    
    public List<Contact> updateContactList = new List<Contact>();
    public static List<String> fieldString =new List<String>{'LastName','BatchAssignment_c', 'MyDatec', 'MyDateAndTimec', 'MyTextAreac', 'Status_c'};
        
        public String csvString;
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator([SELECT Id,LastName, BatchAssignment_c, MyDatec, MyDateAndTimec, MyTextAreac, CreatedDate, Statusc,sequence_number_c FROM Contact where CreatedDate = today]);
    }
    
    public void execute(Database.BatchableContext bc, List<Contact> conList){
        System.debug('Hello');
        for(Contact c : conList){
            c.Status__c = 'Ready for approval';
                updateContactList.add(c);
                system.debug('goen in conList'); 
          }
        update updateContactList;
        system.debug('updateContactList' + updateContactList);

        csvString = String.join(fieldString,',')+ '\n';  
        for(Contact c : updateContactList){
            
            for(Integer i=0;i<fieldString.size();i++){
                csvString += c.get(fieldString[i])+',';
                
            }
            csvString = csvString + '\n';
            
        }
        System.debug(csvString);
        //c.CreatedDate == Date.today().addDays(-1)
    }
    
    public void finish(Database.BatchableContext bc){
        System.debug(csvString);
        System.debug('fields names are---->'+fieldString);
        System.debug('records are---->'+updateContactList);
        Messaging.EmailFileAttachment csvAttc = new Messaging.EmailFileAttachment();
        blob csvBlob = Blob.valueOf(csvString);
        string csvname= 'Contact.csv';
        csvAttc.setFileName(csvname);
        csvAttc.setBody(csvBlob);
        Messaging.SingleEmailMessage email =new Messaging.SingleEmailMessage();
        String[] toAddresses = new list<string> {UserInfo.getUserEmail()};
            String subject ='Contact CSV';
        email.setSubject(subject);
        email.setToAddresses( toAddresses );
        email.setPlainTextBody('Contact CSV ');
        email.setFileAttachments(new Messaging.EmailFileAttachment[]{csvAttc});
        Messaging.SendEmailResult [] r = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});
       
    }
    
    
    
}*/


/*public class HandlerOfBatchForContact implements Schedulable{
  public void execute(SchedulableContext sc) {        
        BatchForContact bfcInstance = new BatchForContact();
        Database.executeBatch(bfcInstance);
    }
}*/


/*@isTest
private class TestBatchUpdateStatus {
    @isTest
    static void testBatchUpdateStatus() {
        // Create test data
        List<Contact> contacts = new List<Contact>();
        for (Integer i = 0; i < 10; i++) {
            Contact c = new Contact();
            c.FirstName = 'Test';
            c.LastName = 'Contact ' + i;
            c.status__c = 'Approved';
            contacts.add(c);
        }
        insert contacts;
        system.debug(contacts);

        // Update the created date of the test contacts to yesterday
        //for (Contact c : contacts) {
            // Test.setCreatedDate(c.Id, DateTime.newInstance(2023, 01, 04));
           // System.debug(c.Id + ' ' + c.Status__c);
        //}
        contacts = [SELECT Id, CreatedDate, createdbyId FROM Contact];
        for(Contact c : contacts){
      System.debug(c.CreatedDate + ' ' + c.CreatedById);
            Test.setCreatedDate(c.Id, DateTime.newInstance(2023, 01, 06));
            System.debug(c.CreatedDate + ' ' + c.CreatedById);
        }
        update contacts;
        
        
        

        // Test the batch Apex class
        Test.startTest();
        BatchForContact batch = new BatchForContact();
        Database.executeBatch(batch);
        Test.stopTest();

        // Verify that the batch Apex class correctly updated the Status__c field
        for (Contact c : contacts) {
            Contact updatedContact = [SELECT Status__c FROM Contact WHERE Id = :c.Id];
            System.assertEquals('Ready for approval', updatedContact.Status__c);
        }
    }
}*/

//---Test class trigger---//
/*@isTest
public class TestDataFactorySequenceContact {
    public static List<Account> createAccounts(Integer numAccts){
        List<Account> testAccts = new List<Account>();
        for(Integer i=1;i<=numAccts;i++) {
            testAccts.add(new Account(Name = 'TestAcct'+i));
        }
        insert testAccts; 
        return testAccts;
    }    
    public static List<Contact> createContacts(Integer numCons , Account acc){
        List<Contact> conList = new List<Contact>();
        for(Integer i=1;i<=numCons;i++) {
            Contact con = new Contact(lastName = acc.Name + 'Contact', AccountId = acc.Id);
            conList.add(con);
        }
        insert conList; 
        return conList;
    }
    public static List<Contact> createContactyesterday(Integer num, Account acc) {
        List<Contact> conList = new List<Contact>();
        for(Integer i=1;i<=num;i++) {
            conList.add(new Contact(LastName='YesterRecord'+i,AccountId = acc.Id,
                                    Date__c = Date.newInstance(2021,12,25),
                                    DateTime__c = DateTime.newInstance(2016,08,17,22,12,05),
                                    Boolean__c = true,
                                    TextArea__c = 'Hello,How are you'));
        }
        insert conList;
        DateTime yesterday = DateTime.now().addDays(-1);
        for(Contact cc : conList) {
            Test.setCreatedDate(cc.Id, yesterday);                    
        }
        return conList;
    }
}*/


/*@isTest
public class SequenceContactHandlerTest {
    @testSetup
    static void setup(){
        List<Account> testAccts = TestDataFactorySequenceContact.createAccounts(2);
        List<Contact> testCons = TestDataFactorySequenceContact.createContacts(10,testAccts[0]);
    }
    @isTest
    static void insertContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        for(Integer i=1;i<=5;i++){
            Contact c2 = new Contact(lastName = 'ValidContact'+i, sequence_number__c = 2, AccountId = acc.Id);
            con.add(c2);
        }
        for(Integer i=1;i<=5;i++){
            Contact c1 = new Contact(lastName = 'InvalidContact'+i, AccountId = acc.Id);
            con.add(c1);
        }
        insert con;
    }
    @isTest
    static void insertContact1(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        Integer k =1;
        for(Integer i=1;i<=5;i++){
            if(k == 3){
                k++;
            }
            Contact c2 = new Contact(lastName = 'ValidContact'+i, sequence_number__c = k, AccountId = acc.Id);
            con.add(c2);
            k++;
        }
        for(Integer i=1;i<=5;i++){
            Contact c1 = new Contact(lastName = 'InvalidContact'+i, AccountId = acc.Id);
            con.add(c1);
        }
        insert con;
    }
    @isTest
    static void updateContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        for(Contact c1 : cc){
            c1.Sequence_Number__c = 5;
            con.add(c1);
        }
        update con;
    }
    @isTest
    static void updateContact1(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        List<Contact> con = new List<Contact>();
        for(Contact c1 : cc){
            c1.Sequence_Number__c = Null;
            con.add(c1);
        }
        update con;
    }
    @isTest
    static void updateContact2(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        List<Contact> con = new List<Contact>();
        Integer i = 1;
        for(Contact c1 : cc){
            if(i==3){
                i++;
            }
            c1.Sequence_Number__c = i;
            con.add(c1);
            i++;
        }
        update con;
    }
    @isTest
    static void deleteContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        delete cc;
    }
    @isTest
    static void undeleteContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        delete cc;
        undelete cc;
    }
}*/

//----Update Trigger----//
/*public static void beforeUpdateHandler(Map<Id,Contact> conNewMap, Map<Id,Contact> conOldMap){
        if(isCalled == false) {
            isCalled = true;
            Set<Id> accIds = new Set<Id>();
            List<Contact> conNewList = conNewMap.values();
            for(Contact con : conNewList){
                accIds.add(con.AccountId);
            }
            for(Contact con : conOldMap.values()){
                accIds.add(con.AccountId);
            }

            List<Account> accList = [Select Id, (Select Id, Sequence_Number__c from Contacts) from Account Where Id In: accIds];
            Map<Id,List<Contact>> existAccConMap = new Map<Id,List<Contact>>();

            for(Account acc : accList){
                existAccConMap.put(acc.Id , acc.contacts);
            }
            Map<Id, Contact> existConMapToUpdate = new Map<Id, Contact>();

            //------Update Existing Contacts------//
            for(Id conId : conNewMap.keySet()){
                 System.debug('newcon is : ' + conNewMap.get(conId));               
                Contact newCon = conNewMap.get(conId);
                Contact oldCon = conOldMap.get(conId);
                List<Contact> existingCon = existAccConMap.get(oldCon.AccountId);
                for(Contact exCon : existingCon){
                    System.debug('Existing Contact : ' + exCon);
                    System.debug('Old Contact : ' + oldCon.Sequence_Number__c);
                    System.debug('New Contact : ' + newCon.Sequence_Number__c);
                    
                    if((newCon.Sequence_Number_c == null || newCon.Sequence_Numberc <= 0 || newCon.Sequence_Numberc > existingCon.size()) && oldCon.Sequence_Numberc != null && (exCon.Sequence_Numberc > oldCon.Sequence_Number_c ) && exCon.Id != newCon.Id && !conNewMap.containsKey(exCon.Id)){
                        System.debug('Contact before update : ' + exCon);
                        exCon.Sequence_Number_c =   exCon.Sequence_Number_c - 1;
                        System.debug('Contact after update : ' + exCon);
                        existConMapToUpdate.put(exCon.Id,exCon);
                    }
                    //.........Within Range..........//
                    if(exCon.Sequence_Number_c > oldCon.Sequence_Numberc && exCon.Sequence_Numberc <= newCon.Sequence_Number_c && !conNewMap.containsKey(exCon.Id)){
                        System.debug('inside second old : ' + oldCon.Sequence_Number__c);
                        System.debug('inside second new : ' + newCon.Sequence_Number__c);
                        System.debug('inside second excon : ' + excon.Sequence_Number__c);
                        exCon.Sequence_Number_c =   exCon.Sequence_Number_c - 1;
                        existConMapToUpdate.put(exCon.Id,exCon);
                    }
                    else if(excon.Sequence_Number_c < oldCon.Sequence_Numberc && exCon.Sequence_Numberc >= newCon.Sequence_Number_c && !conNewMap.containsKey(exCon.Id)){
                        excon.Sequence_Number_c = excon.Sequence_Number_c + 1;
                        existConMapToUpdate.put(exCon.Id,exCon);
                    }
                    System.debug('oldcon : ' + oldCon.AccountId);
                    System.debug('newcon : ' + newCon.AccountId);
                    System.debug('excon : ' + excon.Sequence_Number__c);
                    System.debug('oldcon : ' + oldCon.Sequence_Number__c);
                    //-------re-parenting update case----------//
                    if(oldCon.AccountId != newCon.AccountId && exCon.Sequence_Number_c > oldCon.Sequence_Number_c){
                        excon.Sequence_Number_c = excon.Sequence_Number_c - 1;
                        existConMapToUpdate.put(exCon.Id,exCon);
                    }
                }
            }                       
            update existConMapToUpdate.values();
 
            //------Update New Contacts which are null------// 
            Integer dec =  0;
            Integer i = 1;
            for(Id conId : conNewMap.keySet()){
                                
                Contact newCon = conNewMap.get(conId);
                Contact oldCon = conOldMap.get(conId);
                List<Contact> existingCon = existAccConMap.get(newCon.AccountId);
                
                for(Contact existCon : existingCon){
                    System.debug('Existing Contact : ' + existCon);
                    System.debug('Old Contact : ' + oldCon.Sequence_Number__c);
                    System.debug('New Contact : ' + newCon.Sequence_Number__c);
                    
                    if(oldCon.Sequence_Number_c != null && (newCon.Sequence_Numberc == null || newCon.Sequence_Numberc <= 0 || newCon.Sequence_Number_c > existingCon.size())){
                        newCon.Sequence_Number__c = existingCon.size() - dec;
                        dec++;
                    }
                    
                }
                List<Contact> newExistingCon = existAccConMap.get(newCon.AccountId);
                
                if(oldCon.AccountId != newCon.AccountId){
                    newCon.Sequence_Number__c = newExistingCon.size() + i;
                    i++;
                }

            }
        }
    }
}*/