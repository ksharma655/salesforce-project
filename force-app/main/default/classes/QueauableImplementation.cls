public class QueauableImplementation implements System.Queueable {
    public void execute(QueueableContext content){
        Account acct = new Account(Name = 'KaranSharmaAccount11');
        insert acct;
        System.debug('Account is--->>'+acct);
    }
}