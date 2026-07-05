trigger RelatedAccountTrigger on Account (after insert) {
    if(trigger.isAfter){
        if(trigger.isInsert){
            CreateRelatedAccountRecord.CreateContact(trigger.new);
        }
    }
}