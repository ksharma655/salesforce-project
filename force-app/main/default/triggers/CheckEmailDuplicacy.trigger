trigger CheckEmailDuplicacy on Contact (before insert,before update) {
    if(trigger.isBefore){
        if(trigger.isInsert){
            CheckEmailDuplicacy.CheckEmailInsert(trigger.new);
        }
        else if(trigger.isUpdate){
            CheckEmailDuplicacy.CheckEmailUpdate(trigger.new);
        }
    }

}