trigger OpportunityStageTrigger on Opportunity (after insert,before update) {
    if(trigger.isBefore){
        if(trigger.isInsert){
            OpportunityStage.changeRating(trigger.new);
        }
        if(trigger.isUpdate){
             OpportunityStage.changeRating(trigger.new);
        }
    }
    if(trigger.isAfter){
        if(trigger.isInsert){
            OpportunityStage.changeRating(trigger.new);
        }
    }
}