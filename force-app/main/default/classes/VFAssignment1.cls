public class VFAssignment1 {
    public List<Account> acct{get;set;}
    public Account acctId{get;set;}
  
    public VFAssignment1(){
        
        acct = new List<Account>();
        acct = [SELECT Id,Name,Industry,Rating FROM Account];
         acctId=acct[0];
    }
    public pageReference save(){
      
        Database.upsert(acct);
        PageReference pg = new PageReference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
        return pg;
    }
    public void QuickSave(){
        
    }
    public pageReference Edit(){
        Database.update(acct);
        pageReference pg = new pageReference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
        return pg;
    }
    public pageReference DeleteRecord(){
       Database.delete(acctId);
        pageReference pg = new pageReference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
       return pg;
    }
}