public class CustomLoginForm {
	@AuraEnabled
    public static String login(String userName, String password, String startUrl){
        try{
            ApexPages.pageReference lgn = Site.login(userName,password,startUrl);
            aura.redirect(lgn);
            return 'success';
        }catch(Exception e){
          System.debug('e.getMessage()');  
          return e.getMessage();
        }
    }
}