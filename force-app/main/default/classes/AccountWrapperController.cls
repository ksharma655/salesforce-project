public class AccountWrapperController{

    public class AccountWrapper{
        @AuraEnabled public Account acc {get;set;}
        @AuraEnabled public Integer numberOfContact {get;set;}
        @AuraEnabled public Boolean isSelected {get;set;}

        public AccountWrapper(Account a, Integer ContactCount){
            this.acc = a;
            this.numberOfContact = ContactCount;
            this.isSelected = false;
        }
    }

    @AuraEnabled(cacheable = true)
        public static List<AccountWrapper> getWrapedAccount(){
            List<AccountWrapper> wrapList = new List<AccountWrapper>();

            List<Account> accList = [SELECT Id, Name FROM Account Limit 10];

            for(Account a : accList){
                Integer contactCount = [SELECT COUNT() From Contact WHERE AccountId = :a.Id];
                wrapList.add(new AccountWrapper(a,contactCount));
            }
            return wrapList;
        }

}