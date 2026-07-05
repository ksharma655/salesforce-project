public class VFassignment2 {
    public List<Account> accList{get;set;}
    
    public VFassignment2(){
        accList = new List<Account>();
        accList = [SELECT Id,Name,Rating,Industry FROM Account];
    }
    
   
    public pageReference save(){
      	Database.upsert(accList);
        PageReference pg = new PageReference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
        return pg;   
    }
    public void Quicksave(){
        
    }
   
}