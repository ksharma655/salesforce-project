trigger UpdateChildCountOnAccount on Account (after insert, after update, after delete, after undelete) {
    
    set<Id> accountIds = new set<Id>();
    if(trigger.isInsert || trigger.isUpdate || trigger.isUndelete) {
        for(Account acct : trigger.new){
            accountIds.add(acct.Id);
        }
    }
    if(trigger.isDelete){
        for(Account acct : trigger.old){
            accountIds.add(acct.Id);
        }
    }
    
    List<Contact> conList = new List<Contact>();
    conList = [SELECT Id,AccountId FROM Contact WHERE AccountId IN :accountIds];
    Map<Id,Integer> contactCounts = new Map<Id,Integer>();
    for(Contact con : conList){
        if(contactCounts.containsKey(con.AccountId)){
            contactCounts.put(con.AccountId, contactCounts.get(con.AccountId)+1);
        } else {
            contactCounts.put(con.AccountId, 1);
        }
    }
    //Update Account with new count
    List<Account> accList = new List<Account>();
    for(Id accountId : accountIds){
        Integer count = contactCounts.containsKey(accountId) ? contactCounts.get(accountId) : 0;
        //accList.add(new Account(Id = accountId, Number_of_contacts = count));
    }
    if(!accList.isEmpty()){
        update accList;
    }
}