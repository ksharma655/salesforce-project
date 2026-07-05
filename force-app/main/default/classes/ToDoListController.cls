public with sharing class ToDoListController {

    @AuraEnabled
     public static Task insertTask(String name){

        Task task = new Task(
            Subject = name,
            OwnerId = UserInfo.getUserId(),
            Status = 'Not Started',
            Priority = 'Normal');

            insert task;
            //reurn task;
            return task;
     }

     @AuraEnabled
     public static Boolean deleteTask(Id recordId){

        Database.delete(recordId);
        //delete recordId;
        //system.System.debug('delete task is--->>'+recordId);
        return true;

     }
}