public class CustomLoginHomePage {
	 @AuraEnabled 
    public static user fetchUser(){
       User u = [select id,Name,ContactId from User where id =: userInfo.getUserId()];
        System.debug('Id is--->'+u);
        return u;
    }
}