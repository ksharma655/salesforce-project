trigger RestrictUserTrigger on Account (before insert,after insert,before update,after update,before delete,after delete,after undelete){
    if(trigger.isBefore){
        if(trigger.isInsert){
            RestrictUser.currentUser(Trigger.new);
        }
        else if (trigger.isUpdate){
            RestrictUser.currentUser(Trigger.new);
        }
        else if(trigger.isDelete){
            RestrictUser.currentUser(Trigger.old);
        }
    }
    else if(trigger.isAfter){
        if(trigger.isInsert){
           RestrictUser.currentUser(Trigger.new); 
        }
        else if(trigger.isUpdate){
            RestrictUser.currentUser(Trigger.new);
        }
        else if(trigger.isDelete){
            RestrictUser.currentUser(Trigger.old);
        }
        else if(trigger.isUndelete){
            RestrictUser.currentUser(Trigger.new);
        }
    }
}