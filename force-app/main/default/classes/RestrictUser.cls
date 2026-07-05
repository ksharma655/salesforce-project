public class RestrictUser {
    public static void currentUser(List<Account> recList){
        for(Account acc: recList){
            if(UserInfo.getUserId()=='0055g00000GpKoq'){
                acc.addError('This user cannot create update or delete account');
            }
        }
    }

}