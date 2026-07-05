public class VFAssignment3 {
    public List<Account> accList{get;set;}
    String s='All Account';

    public VFAssignment3(){
        accList = new List<Account>();
        accList = [SELECT Id,Name,Rating,Industry FROM Account];
    }
    public string getString(){
        return s;
    }
    public void setString(String s){
        this.s = s;
    }
    public pageReference save(){
        Database.upsert(accList);
        PageReference pg = new PageReference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
        return pg;
    }
    public void Quicksave() {
        
    }
     public void change(){
        String dmqry = 'SELECT Id, Name, Rating, Industry FROM Account';
        
        if(s=='My Accounts'){
            id oId = userInfo.getUserId();
            dmqry = dmqry+' WHERE OwnerId = :oId';
        }
        if(s=='New Last Week'){
            dmqry = dmqry+' WHERE createddate = LAST_N_DAYS:4';
        }
        if(s=='New This Week'){
            dmqry = dmqry+ ' WHERE CreatedDate < THIS_WEEK';
        }
        if(s=='Recently Viewed Accounts'){
            
        }
        accList = database.query(dmqry);
    }
}