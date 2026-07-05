trigger ContactGenderCheckTrigger on Contact (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    System.debug('Contact Gender Check Trigger is running');
    new ContactGenderCountHandler().run();
}