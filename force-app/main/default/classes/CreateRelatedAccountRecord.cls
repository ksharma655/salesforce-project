public class CreateRelatedAccountRecord {
    public static void CreateContact(List<Account> accLst){
        List<Contact> conList = new List<Contact>();
        for(Account ac: accLst){
            conList.add(new Contact(LastName = ac.Name,FirstName = ac.Name+'New',AccountId=ac.Id));
        }
        insert conList;
    }
}