global class TestBatch implements Database.batchable<sObject>{
    global database.QueryLocator start(Database.BatchableContext BC){
        
        String query = 'SELECT Id,name FROM Account';
        return database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext BC, List<Account> scope){
        List<Account> acctToUpdate = new List<Account>();
        for(Account acct : scope){
            acct.name = 'True';
            acct.numberofEmployees = 55;
            acctToUpdate.add(acct);
        }
        update acctToUpdate;
    }
    global void finish(Database.BatchableContext BC){
        
    }
}