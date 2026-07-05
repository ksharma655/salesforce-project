global class ContactStateChangeSchedule implements Schedulable {
   global void execute(SchedulableContext sc) {
      ContactStateChangeBatch cst = new ContactStateChangeBatch(); 
      Database.executeBatch(cst);
   }
}