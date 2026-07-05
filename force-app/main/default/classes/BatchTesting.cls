@isTest
private class BatchTesting {
	@isTest
    static void BatchTestingUpdate(){
        List<Contact> conts = new List<Contact>();
        for(Integer i = 1;i<=5;i++){
            Contact con = new Contact();
         	con.FirstName = 'Virat';
         	con.LastName  = 'kohli'+i;
            con.Status__c = 'Approved';
            conts.add(con);
        }
        insert conts;
        Datetime yesterday = Datetime.now()-1;
        for(Contact ct : conts){
            Test.setCreatedDate(ct.id, yesterday);
        }
        update conts;
                
        Test.startTest();
        BatchContactAssignment bca = new BatchContactAssignment();
        Database.executeBatch(bca);
        Test.stopTest();
        for(Contact c : conts){
            Contact updatedContact = [SELECT Status__c FROM Contact WHERE Id = :c.Id];
            System.assertEquals('Ready for Approval',updatedContact.Status__c);
        }
    }
}