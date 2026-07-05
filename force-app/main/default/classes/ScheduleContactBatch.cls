public class ScheduleContactBatch implements Schedulable {
	 public void execute(SchedulableContext sc){
        BatchContactAssignment bca = new BatchContactAssignment();
        database.executeBatch(bca);
    }
}