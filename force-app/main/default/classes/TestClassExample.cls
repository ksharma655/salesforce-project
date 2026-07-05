@isTest
public class TestClassExample {
    
	@isTest
    static void testAccount(){
        Account acct1 = new Account(Name = 'Test1', Industry = 'Technology');
        Account acct2 = new Account(Name = 'Test2', Industry = 'Finance');
        insert new List<Account>{acct1,acct2};
            
        Opportunity oppt1 = new Opportunity(Name = 'Opp1',AccountId = acct1.Id,StageName = 'Prospecting',CloseDate = Date.today().addDays(30));
        Opportunity oppt2 = new Opportunity(Name = 'Oppt2',AccountId = acct2.Id,StageName = 'Qualification',CloseDate = Date.today().addDays(10));
        insert new List<Opportunity>{oppt1,oppt2};
            
            List<Opportunity> oppList = [SELECT Id,Name,StageName,AccountId FROM Opportunity where id IN :new List<Id>{oppt1.Id,oppt2.id}];
    		
        	Test.startTest();
        	AccountUtilityHandler.updateOppStagesBasedOnAccount(oppList);
        	Test.stopTest();
        
        	List<Opportunity> opList = [SELECT ID,StageName from Opportunity where id In :oppList];
        	
        	System.assertEquals('Qualification', opList[0].StageName, 'Tech Industry → Qualification');
        	System.assertEquals('Prospecting', opList[1].StageName, 'Finance Industry → Prospecting');
    }
}