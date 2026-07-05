public class actionStatusImage {
    public Account account{get;set;}
    public actionStatusImage(){
        account = new Account();
    }
    public Pagereference save(){
        upsert account;
        pagereference p = new pagereference('https://briskminds-5f-dev-ed.my.salesforce.com/001/o');
        return p;
    }
}