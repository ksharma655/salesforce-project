trigger ContactTrigger on Contact (before insert, after delete, after undelete, before update) {
   // ContactTiggerHelper cth = new ContactTiggerHelper();
   
   
    if(trigger.isBefore && trigger.isInsert){
        if(ContactTiggerHelper.isrecursion == true) {
            ContactTiggerHelper.isrecursion = false;
            ContactTiggerHelper.createRecords(trigger.new);
        }       
    }
    else if(trigger.isAfter && trigger.isDelete){
        if(ContactTiggerHelper.isrecursion == true){
            ContactTiggerHelper.isrecursion = false;
            ContactTiggerHelper.afterDelete(Trigger.Old); 
        } 
    }
    else if(trigger.isAfter && Trigger.isUndelete){
        if(ContactTiggerHelper.isrecursion == true){
            ContactTiggerHelper.isrecursion = false;
            ContactTiggerHelper.afterUndelete(Trigger.new);
        }
    }
    else if(trigger.isBefore && trigger.isUpdate){
        if(ContactTiggerHelper.isrecursion == true){
            ContactTiggerHelper.isrecursion = false;
            ContactTiggerHelper.beforeUpdateHandler(Trigger.newMap,Trigger.oldMap); 
        }
    }
}
/*Trigger On Contact(after undelete) {
    if(Trigger.isAfter && Trigger.isUndelete){
        TriggerHandler.afterUndelete(Trigger.newMap);
    }
}
Trigger On Contact (after delete) {
    if(Trigger.isDelete && Trigger.isAfter) {
        Triggerhandler.afterDelete(Trigger.Old);
    }
}*/