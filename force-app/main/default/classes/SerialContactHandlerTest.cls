@isTest
public class SerialContactHandlerTest {
    @testSetup
    static void setup(){
        List<Account> testAccts = TestDataFactorySerialContact.createAccounts(2);
        List<Contact> testCons = TestDataFactorySerialContact.createContacts(10,testAccts[0]);
    }
    @isTest
    static void insertContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        //List<Contact> cc = [SELECT Id,sequence_number__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        for(Integer i=1;i<=5;i++){
            Contact c2 = new Contact(lastName = 'ValidContact'+i, SerialNumber__c = 2, AccountId = acc.Id);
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
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        Integer k =1;
        for(Integer i=1;i<=5;i++){
            if(k == 3){
                k++;
            }
            Contact c2 = new Contact(lastName = 'ValidContact'+i, SerialNumber__c = k, AccountId = acc.Id);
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
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id];
        List<Contact> con = new List<Contact>();
        for(Contact c1 : cc){
            c1.SerialNumber__c = 5;
            con.add(c1);
        }
        update con;
    }
    @isTest
    static void updateContact1(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        List<Contact> con = new List<Contact>();
        for(Contact c1 : cc){
            c1.SerialNumber__c = Null;
            con.add(c1);
        }
        update con;
    }
    @isTest
    static void updateContact2(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        List<Contact> con = new List<Contact>();
        Integer i = 1;
        for(Contact c1 : cc){
            if(i==3){
                i++;
            }
            c1.SerialNumber__c = i;
            con.add(c1);
            i++;
        }
        update con;
    }
    @isTest
    static void deleteContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        delete cc;
    }
    @isTest
    static void undeleteContact(){
        Account acc = [SELECT Id FROM Account LIMIT 1];
        List<Contact> cc = [SELECT Id,SerialNumber__c FROM Contact WHERE AccountId =: acc.Id LIMIT 3];
        delete cc;
        undelete cc;
    }
}