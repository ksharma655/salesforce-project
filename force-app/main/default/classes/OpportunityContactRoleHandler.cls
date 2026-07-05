/*
 Class Name : OpportunityContactRoleHandler
 Author     : Karan Sharma
 Date       : 25-05-2026

 Handles automatic Opportunity Contact Role creation
 for Closed Won Opportunities.
*/

public with sharing class OpportunityContactRoleHandler {

    // Constants
    private static final String CLOSED_WON_STAGE = 'Closed Won';
    private static final String DEFAULT_ROLE = 'Family Member';

    /*
     Creates Opportunity Contact Roles
     for eligible Opportunities.
    */
    public static void addRolesForClosedWon(List<Opportunity> newList, Map<Id, Opportunity> oldMap) {

        // Store valid Opportunities and related Accounts
        List<Opportunity> wonOpps = new List<Opportunity>();
        Set<Id> oppIds = new Set<Id>();
        Set<Id> accountIds = new Set<Id>();

        // Identify Opportunities moved to Closed Won
        for(Opportunity opp : newList){

            Boolean isClosedWon = opp.StageName == CLOSED_WON_STAGE;
            Boolean wasClosedWon = false;

            // Check previous stage for update scenario
            if(oldMap != null && oldMap.containsKey(opp.Id)){
                wasClosedWon = oldMap.get(opp.Id).StageName == CLOSED_WON_STAGE;
            }

            // Add only valid Opportunities
            if(isClosedWon && !wasClosedWon && opp.AccountId != null){

                wonOpps.add(opp);
                oppIds.add(opp.Id);
                accountIds.add(opp.AccountId);
            }
        }

        // Exit if no valid Opportunities found
        if(wonOpps.isEmpty()){
            return;
        }

        // Map Account -> Contacts
        Map<Id, List<Contact>> accountToContacts = new Map<Id, List<Contact>>();

        for(Contact con : [SELECT Id, AccountId FROM Contact WHERE AccountId IN :accountIds]){

            // Initialize Contact list for Account
            if(!accountToContacts.containsKey(con.AccountId)){
                accountToContacts.put(con.AccountId, new List<Contact>());
            }

            // Add Contact under Account
            accountToContacts.get(con.AccountId).add(con);
        }

        // Map Opportunity -> Existing Contact Roles
        Map<Id, Set<Id>> existingRolesMap = new Map<Id, Set<Id>>();

        for(OpportunityContactRole ocr : [SELECT OpportunityId, ContactId FROM OpportunityContactRole WHERE OpportunityId IN :oppIds]){

            // Initialize Contact Id Set for Opportunity
            if(!existingRolesMap.containsKey(ocr.OpportunityId)){
                existingRolesMap.put(ocr.OpportunityId, new Set<Id>());
            }

            // Store existing Contact Id
            existingRolesMap.get(ocr.OpportunityId).add(ocr.ContactId);
        }

        // Store new OCR records
        List<OpportunityContactRole> ocrList = new List<OpportunityContactRole>();

        // Create OCR records
        for(Opportunity opp : wonOpps){

            List<Contact> relatedContacts = accountToContacts.get(opp.AccountId);

            // Skip if Account has no Contacts
            if(relatedContacts == null){
                continue;
            }

            for(Contact con : relatedContacts){

                // Check existing OCR
                Boolean alreadyExists =
                    existingRolesMap.containsKey(opp.Id) &&
                    existingRolesMap.get(opp.Id).contains(con.Id);

                // Create OCR only if not already present
                if(!alreadyExists){

                    ocrList.add(
                        new OpportunityContactRole(
                            OpportunityId = opp.Id,
                            ContactId = con.Id,
                            Role = DEFAULT_ROLE,
                            IsPrimary = false
                        )
                    );
                }
            }
        }

        // Insert OCR records
        if(!ocrList.isEmpty()){

            Database.SaveResult[] results = Database.insert(ocrList, false);

            // Log failed records
            for(Integer i = 0; i < results.size(); i++){

                if(!results[i].isSuccess()){

                    for(Database.Error err : results[i].getErrors()){

                        System.debug('OCR Insert Failed -> ' + err.getMessage());
                    }
                }
            }
        }
    }
}