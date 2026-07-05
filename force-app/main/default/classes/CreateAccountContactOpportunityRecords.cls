public class CreateAccountContactOpportunityRecords {
    public static void createRecords(List<Lead> ldlst){
        List<Account> accLst = new List<Account>();
        List<Contact> conLst = new List<Contact>();
        List<Opportunity> oppLst = new List<Opportunity>();
        for(Lead rec: ldLst){
            accLst.add(new Account(Name = rec.FirstName));
            conLst.add(new Contact(LastName = rec.LastName,FirstName = rec.FirstName));
            oppLst.add(new Opportunity(Name = rec.FirstName,StageName= 'Prospecting',CloseDate = System.today().addMonths(1)));
        }
        insert accLst;
        insert conLst;
        insert oppLst;
    }
}