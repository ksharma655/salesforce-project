public class OpportunityStage {
    public static void changeRating(List<Opportunity> oplst){
        List<Id> accid = new List<Id>();
        List<Account> updtAcc = new List<Account>();
        for(Opportunity op:[SELECT stageName,Accountid From Opportunity WHERE id IN :oplst]){
            if(op.StageName == 'Closed won'){
                accid.add(op.AccountId);
            }
        }
        for(Account rt: [SELECT rating,Name FROM Account WHERE id IN :accid]){
            rt.rating = 'Hot';
            updtAcc.add(rt);
        }
        update updtAcc;
    }
}