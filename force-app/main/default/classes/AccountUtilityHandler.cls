public class AccountUtilityHandler {

    public static void updateOppStagesBasedOnAccount(List<Opportunity> oppList) {
        Set<Id> accountIds = new Set<Id>();

        // Collect related Account Ids
        for (Opportunity opp : oppList) {
            if (opp.AccountId != null) {
                accountIds.add(opp.AccountId);
            }
        }

        // Query Account Industry
        Map<Id, Account> accMap = new Map<Id, Account>(
            [SELECT Id, Industry FROM Account WHERE Id IN :accountIds]
        );

        // Loop through Opportunities and update Stage based on Account Industry
        for (Opportunity opp : oppList) {
            if (accMap.containsKey(opp.AccountId)) {
                String industry = accMap.get(opp.AccountId).Industry;

                if (industry == 'Technology') {
                    opp.StageName = 'Qualification';
                } else if (industry == 'Finance') {
                    opp.StageName = 'Prospecting';
                }
            }
        }

        update oppList;
    }
}