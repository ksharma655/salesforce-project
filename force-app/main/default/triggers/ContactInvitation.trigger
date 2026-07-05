trigger ContactInvitation on Contact (after insert) {
    Map<Id, Contact>IdContactmap = new Map<Id, Contact>();
    for(Contact con : trigger.new){
        if(con.email != null){
            IdContactmap.put(con.Id, con);
            System.debug('IdContactmap-->>'+IdContactmap);
        }
    }
    if(IdContactmap.size()> 0){
        //database.executeBatch(new ContactEmailSendNotificationCreation(IdContactmap));
    }
}