public class comboboxDemoClass {
    @AuraEnabled
    public static List<Account> getAccounts() {
        List<Account> accountList = [SELECT ID,Name FROM Account];
        return accountList;
    }
}