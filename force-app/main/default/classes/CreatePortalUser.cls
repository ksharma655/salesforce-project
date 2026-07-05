/*public class CreatePortalUser {
    public static void createPortalUser(String firstName, String lastName, String email, String portalRole, Id contactId) {
        System.debug('first name--->>'+firstName);
        System.debug('lastName name--->>'+lastName);
        System.debug('email name--->>'+email);
        System.debug('portalRole name--->>'+portalRole);
        System.debug('contactId name--->>'+contactId);
        if (String.isBlank(firstName) || String.isBlank(lastName) || String.isBlank(email) || String.isBlank(portalRole) || contactId == null) {
            return;
        }
        
        User newUser = new User();
        newUser.FirstName = firstName;
        newUser.LastName = lastName;
        newUser.Email = email;
        newUser.Alias = 'test123';
        newUser.Username = email + System.now().millisecond();
        newUser.EmailEncodingKey = 'UTF-8';
        newUser.LanguageLocaleKey = 'en_US';
        newUser.LocaleSidKey = 'en_US';
        newUser .TimeZoneSidKey = 'America/Chicago';
        newUser.CommunityNickname = email;
        newUser.ContactId = contactId;
        newUser.ProfileId = [SELECT Id,name,CreatedDate FROM Profile WHERE Name = 'Partner Community User'].Id;
        
         if (portalRole.equalsIgnoreCase('kshar Partner Person Account')) {
            newUser.UserRoleId = [SELECT Id FROM UserRole WHERE Name = 'kshar Partner Person Account' LIMIT 1].Id; 
        } else {
            return;
        }
        
        try {
            System.debug('newUser is 1 ---->'+newUser);
            insert newUser;
            System.debug('newUser is 2 ---->'+newUser);
        } catch (Exception e) {
            return;
        }        
    }
}*/
public class CreatePortalUser {
    public static void createAccountAndContact(String firstName, String lastName, String email, String portalRole) {
        if (String.isBlank(firstName) || String.isBlank(lastName) || String.isBlank(email) || String.isBlank(portalRole)) {
            return;
        }
        
        Account acct = new Account();
        acct.Name = firstName + ' ' + lastName + '\'s Account';
        
        Contact cont = new Contact();
        cont.FirstName = firstName;
        cont.LastName = lastName;
        cont.Email = email;
        cont.AccountId = acct.Id;
        
        try {
            insert acct;
            insert cont;
            System.debug('acct--->>'+acct);
            System.debug('cont--->>'+cont);
            
            createPortalUserAsync(cont.Id, email, firstName, lastName, portalRole);
        } catch (Exception e) {
            
        }
    }
    
    @future
    public static void createPortalUserAsync(Id contactId, String email, String firstName, String lastName, String portalRole ) {
        System.debug('contactId--->>'+contactId);
        System.debug('email--->>'+email);
        System.debug('firstName--->>'+firstName);
        System.debug('lastName--->>'+lastName);
        System.debug('portalRole--->>'+portalRole);
        try {
            User newUser = new User();
            newUser.FirstName = firstName;
            newUser.LastName = lastName;
            newUser.Email = email;
            newUser.Alias = 'test123';
            newUser.Username = email + System.now().millisecond();
            newUser.EmailEncodingKey = 'UTF-8';
            newUser.LanguageLocaleKey = 'en_US';
            newUser.LocaleSidKey = 'en_US';
            newUser.TimeZoneSidKey = 'America/Chicago';
            newUser.CommunityNickname = email;
            newUser.ContactId = contactId;
            newUser.ProfileId = [SELECT Id FROM Profile WHERE Name = 'Customer Portal Manager Custom' LIMIT 1].Id;
			if (portalRole.equalsIgnoreCase('CEO')) {
            newUser.UserRoleId = [SELECT Id FROM UserRole WHERE Name = 'CEO' LIMIT 1].Id; 
        } else {
            return;
        }    
            System.debug('newUser inserted successfully before-->');
            insert newUser;
            System.debug('newUser inserted successfully-->'+newUser);
        } catch (Exception e) {
            // Handle exception as needed
        }
    }
}