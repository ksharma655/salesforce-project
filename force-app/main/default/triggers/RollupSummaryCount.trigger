trigger RollupSummaryCount on Contact (after insert, after update, after delete, after undelete) {
    
    Set<Id> acctId = new Set<Id>();

    if(trigger.isInsert || trigger.isUpdate || trigger.isUndelete){
        for(Contact con : trigger.new){
            if(con.AccountId != null){
                acctId.add(con.AccountId);
        	}
        }
    }
    if(trigger.isUpdate || trigger.isDelete){
        for(Contact con : trigger.old){
            if(con.AccountId != null){
                acctId.add(con.AccountId);
            }
        }
    }
	
    if(!acctId.isEmpty()){
        List<Account> accList = [SELECT Id,Number_of_Contacts__c,(SELECT Id,Name FROM Contacts)FROM Account WHERE Id IN : acctId];
        //List<Account> accList = [SELECT Id, Number_of_Contacts__c, (SELECT Id FROM Contacts) 
                                 //FROM Account WHERE Id IN : acctId];
        if(!accList.isEmpty()){
            List<Account> updateAcctList = new List<Account>();
            for(Account acc : accList){
                Account objAcc = new Account(Id = acc.Id, Number_of_Contacts__c = acc.Contacts.size());
                updateAcctList.add(objAcc);
            }
            if(!updateAcctList.isEmpty()){
                update updateAcctList;
            }
        }
    }

	Set<Id> accountId = new Set<Id>(); 
    if(trigger.isInsert || trigger.isUpdate || trigger.isUnDelete){
        for(Contact con : trigger.new){
            if(con.AccountId != null){
                accountId.add(con.AccountId);
            } 
        }
    }
    if(trigger.isUpdate || trigger.isDelete){
        for(Contact con : trigger.old){
            if(con.AccountId != null){
                accountId.add(con.AccountId);
            }
        }
    }
    if(!accountId.isEmpty()){
        List<Account> acctList = [SELECT Id,Number_Of_Contacts__c,(SELECT Id FROM Contacts)FROM Account WHERE Id IN : accountId];
        
        if(!acctList.isEmpty()){
            List<Account> updateAccList = new List<Account>();
            for(Account acc : acctList)
            Account accObj = new Account(Id = acc.Id, Number_of_Contacts__c = acc.Contacts.size());
            //updateAccList.add(accObj);
        }
        //update updateAccList;
    }
}