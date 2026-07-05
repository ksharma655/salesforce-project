@isTest
public class TestDataFactorySerialContact {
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
}