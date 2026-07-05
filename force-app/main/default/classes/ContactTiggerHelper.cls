public class ContactTiggerHelper {
    public static Map<Id, Contact> updateExistingContacts = new Map<Id, Contact>();
    public static Map<Id, List<Contact>> accContactsMap = new Map<Id, List<Contact>>();
    public static Map<Id,List<Contact>> newAccConMap = new Map<Id,List<Contact>>();
    public static boolean isrecursion = true;
    
    public static void createRecords(List<Contact> newList){      
        Set<Id> accId = new Set<Id>();        
        for(Contact cc : newList){
            accId.add(cc.AccountId); 
        }       
        List<Account> accList = [SELECT Id,(SELECT Id,Name,SerialNumber__c FROM Contacts) FROM Account WHERE Id IN:accId];        
        Integer i = 0;      
        //-----Existing AccountId, Contact Map--------//
        
        for(Account acct : accList){
            accContactsMap.put(acct.Id, acct.Contacts);
        }        
        //--------New AccountId, Contact Map-------//
        
        for(Contact con : newList){
            if(!newAccConMap.containskey(con.AccountId)){
                newAccConMap.put(con.AccountId,new List<Contact>());
            }
            newAccConMap.get(con.AccountId).add(con);
        }                
        for(Id acctId : accContactsMap.keyset()){
            List<Contact> newconList = new List<Contact>();
            newconList = newAccConMap.get(acctId);
            Integer k = 0;
            Integer s = 0;
            for(Contact con : newconList){
                //Integer conSize = accContactsMap.get(con.AccountId).size() + (newAccConMap.get(con.AccountId).size());
                Integer conSize = accContactsMap.get(con.AccountId).size();
                //System.debug('conSize--->'+conSize);
                if(con.SerialNumber__c == null || con.SerialNumber__c <= 0 || con.SerialNumber__c > conSize) {
                    k++;
                    con.SerialNumber__c = conSize + k;
                }
                else if(con.SerialNumber__c > 0  && con.SerialNumber__c <= conSize){
                    con.SerialNumber__c += s++;
                    
                    for(Contact exicon : accContactsMap.get(acctId)){                  
                        if(con.SerialNumber__c <= exicon.SerialNumber__c){
                            exicon.SerialNumber__c = exicon.SerialNumber__c + 1;
                            updateExistingContacts.put(exicon.Id,exicon);
                        } 
                    } 
                }
            }
        }
        update updateExistingContacts.values();
    }
    
    //--------Update case---------//
    /*public static void updateRecord(Map<Id, Contact> oldMap, Map<Id, Contact> newMap){
Map<Id, List<Contact>> existingContactMap = new Map<Id,List<Contact>>();
//Map<Id, List<Contact>> newContactMap = new Map<Id,List<Contact>>();

Set<Id> accId = new Set<Id>();
List<Contact> conList = newMap.values();
for(Contact con : conList){
accId.add(con.AccountId);
}       
List<Account> accList = [SELECT Id,(SELECT Id,Name,SerialNumber__c FROM Contacts) FROM Account WHERE Id IN:accId]; 
//Integer i = 0;
for(Account acct : accList){
existingContactMap.put(acct.Id, acct.Contacts);
}
Map<Id,Contact> updateExistingContact = new Map<Id,Contact>();

for(Id acctId : newMap.keyset()){
//List<Contact> newCont = new List<Contact>();
//List<Contact> oldCont = new List<Contact>();
Contact newCont = newMap.get(acctId);
System.debug('new map contacts--->'+newCont);

Contact oldCont = oldMap.get(acctId);
System.debug('old map contact--->'+oldCont);

List<Contact> existingCont = existingContactMap.get(newCont.AccountId);
System.debug('existingmap  contact is---->'+existingCont);

for(Contact newCon : existingCont){
System.debug('new contact from existing contact--->'+newCon);
if((newCon.SerialNumber__c == null || newCon.SerialNumber__c <= 0 || newCon.SerialNumber__c > existingCont.size()) && oldCont.SerialNumber__c != null && (newCon.SerialNumber__c > oldCont.SerialNumber__c)){
newCon.SerialNumber__c = newCon.SerialNumber__c -1;
System.debug('new contact serial number--->'+newCon.SerialNumber__c);
System.debug('old Contact serial number--->'+oldCont.SerialNumber__c);
updateExistingContact.put(newCon.Id,newCon);
}
else if(newCon.SerialNumber__c < oldMap.get(acctId).SerialNumber__c  && newCon.SerialNumber__c >= newMap.get(acctId).SerialNumber__c){
System.debug('new contact serial number-->'+newCon.SerialNumber__c);
System.debug('old map serial number--->'+oldMap.get(acctId).SerialNumber__c);
newCon.SerialNumber__c = newCon.SerialNumber__c + 1;
System.debug('new serial number--->'+newCon.SerialNumber__c);
updateExistingContact.put(newCon.Id,newCon);
}
List<Contact> existingCon = existingContactMap.get(newCont.AccountId);

//if(newCont.SerialNumber__c > 0 && newCont.SerialNumber__c <= existingCon.size()){
//  if(newCont.SerialNumber__c > existingCon && oldCont.SerialNumber__c < existingCon){
//    existingCon.SerialNumber__c = existingCon.SerialNumber__c+1;
//  updateExistingContact.put(excon.Id,excon);
// }
//}
}
}
//update updateExistingContact.Values();
//---Update contact---//
Integer a = 0;
for(Id conId : newMap.keyset()){
//List<Contact> newCont = new List<Contact>();
// List<Contact> oldCont = new List<Contact>();
Contact newCont = newMap.get(conId);
Contact oldCont = oldMap.get(conId);
List<Contact> existingCont = existingContactMap.get(newCont.AccountId);
for(Contact con : existingCont){
//Integer contSize = existingContactMap.get(con.AccountId).size();
// System.debug('Size of existing is--->'+contSize);
if(oldCont.SerialNumber__c != null && (newCont.SerialNumber__c == null || newCont.SerialNumber__c<= 0 || newCont.SerialNumber__c > existingCont.size()) && con.Id == newCont.Id){
newCont.SerialNumber__c = existingCont.size() - a;
a++;
}            
isrecursion = true;
}
}
update updateExistingContact.Values();
}*/
    
    public static void beforeUpdateHandler(Map<Id,Contact> conNewMap, Map<Id,Contact> conOldMap){
        
        Set<Id> accIds = new Set<Id>();
        List<Contact> conNewList = conNewMap.values();
        for(Contact con : conNewList){
            accIds.add(con.AccountId);
        }
        for(Contact con : conOldMap.values()){
            accIds.add(con.AccountId);
        }
        
        List<Account> accList = [Select Id, (Select Id, SerialNumber__c from Contacts) from Account Where Id In: accIds];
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
                System.debug('Old Contact : ' + oldCon.SerialNumber__c);
                System.debug('New Contact : ' + newCon.SerialNumber__c);
                
                if((newCon.SerialNumber__c == null || newCon.SerialNumber__c <= 0 || newCon.SerialNumber__c > existingCon.size()) && oldCon.SerialNumber__c != null && (exCon.SerialNumber__c > oldCon.SerialNumber__c ) && exCon.Id != newCon.Id && !conNewMap.containsKey(exCon.Id)){
                    System.debug('Contact before update : ' + exCon);
                    exCon.SerialNumber__c =   exCon.SerialNumber__c - 1;
                    System.debug('Contact after update : ' + exCon);
                    existConMapToUpdate.put(exCon.Id,exCon);
                }
                //.........Within Range..........//
                if(exCon.SerialNumber__c > oldCon.SerialNumber__c && exCon.SerialNumber__c <= newCon.SerialNumber__c && !conNewMap.containsKey(exCon.Id)){
                    System.debug('inside second old : ' + oldCon.SerialNumber__c);
                    System.debug('inside second new : ' + newCon.SerialNumber__c);
                    System.debug('inside second excon : ' + excon.SerialNumber__c);
                    exCon.SerialNumber__c =   exCon.SerialNumber__c - 1;
                    existConMapToUpdate.put(exCon.Id,exCon);
                }
                else if(excon.SerialNumber__c < oldCon.SerialNumber__c && exCon.SerialNumber__c >= newCon.SerialNumber__c && !conNewMap.containsKey(exCon.Id)){
                    excon.SerialNumber__c = excon.SerialNumber__c + 1;
                    existConMapToUpdate.put(exCon.Id,exCon);
                }
                System.debug('oldcon : ' + oldCon.AccountId);
                System.debug('newcon : ' + newCon.AccountId);
                System.debug('excon : ' + excon.SerialNumber__c);
                System.debug('oldcon : ' + oldCon.SerialNumber__c);
                //-------re-parenting update case----------//
                if(oldCon.AccountId != newCon.AccountId && exCon.SerialNumber__c > oldCon.SerialNumber__c){
                    excon.SerialNumber__c = excon.SerialNumber__c - 1;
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
                System.debug('Old Contact : ' + oldCon.SerialNumber__c);
                System.debug('New Contact : ' + newCon.SerialNumber__c);
                
                if(oldCon.SerialNumber__c != null && (newCon.SerialNumber__c == null || newCon.SerialNumber__c <= 0 || newCon.SerialNumber__c > existingCon.size())){
                    newCon.SerialNumber__c = existingCon.size() - dec;
                    dec++;
                }
                
            }
            List<Contact> newExistingCon = existAccConMap.get(newCon.AccountId);
            
            if(oldCon.AccountId != newCon.AccountId){
                newCon.SerialNumber__c = newExistingCon.size() + i;
                i++;
            }
            
        }
    }
    
    
    
    //-------After Delete--------//
    public static void afterDelete(List<Contact> conList) {
        Map<Id, List<Contact>> deleteContact = new Map<Id, List<Contact>>();
        List<Contact> contactsToBeUpdated = new List<Contact>();
        Set<Id> accIds = new Set<Id>();
        for(Contact c: conList) {
            accIds.add(c.AccountId);
        }
        
        List<Contact> contacts = [SELECT ID, SerialNumber__c, AccountId FROM Contact WHERE AccountId IN :accIds ORDER BY SerialNumber__c];
        for(Contact c: contacts) {
            if(!deleteContact.containsKey(c.AccountId) ){
                deleteContact.put(c.AccountId, new List<Contact>());
            }
            
            deleteContact.get(c.AccountId).add(c);
        }
        
        for(Id accId: deleteContact.keySet()) {
            Integer i = 1;
            for(Contact c: deleteContact.get(accId)) {
                if(c.SerialNumber__c != i) {
                    c.SerialNumber__c = i;
                    contactsToBeUpdated.add(c);
                }
                i++;
            }
        }
        if(!contactsToBeUpdated.isEmpty()) {
            update contactsToBeUpdated;
        }
    }
    
    //------After Undelete------//
    public static void afterUndelete(List<Contact> contList) {
        List<Contact> undeleteContact = new List<Contact>();
        Set<Id> accId = new Set<Id>();
        for(Contact c: contList) {
            accId.add(c.AccountId);
        }
        List<Contact> contacts = [SELECT Id, SerialNumber__c, AccountId FROM Contact WHERE AccountId IN :accId AND Id NOT IN:contList ORDER By SerialNumber__c ];
        
        //System.debug('i'+i);
        for(Id acId : accId){
            Integer conSize = contacts.size();
            System.debug('i'+conSize);
            for(Contact cc :contList){                 
                Contact ct = new Contact();
                ct.Id = cc.Id;
                ct.SerialNumber__c = conSize + 1;
                undeleteContact.add(ct);
                conSize++;
            }
            //conSize++;
        }
        update undeleteContact;
    }
}