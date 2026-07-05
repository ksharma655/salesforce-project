trigger LeadCreateAccount on Lead (before insert) {
    if(trigger.isBefore){
        if(trigger.isInsert){
            CreateAccountContactOpportunityRecords.createRecords(trigger.new);
        }
    }

}