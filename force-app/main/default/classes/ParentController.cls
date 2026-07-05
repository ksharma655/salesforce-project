public class ParentController {
	@AuraEnabled
    public static  List<Account> handleDoInit(string accName){
        System.debug('@@@-->'+accName);
        List<Account> accList = new List<Account>([SELECT Id,Name FROM Account Limit 10]);
        return accList;
    }
}