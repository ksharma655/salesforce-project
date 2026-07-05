@RestResource(urlMapping='/v1/BookManagement/')
global class BookManager {
	@httpGet
    global static Test__c doGetTest(){
        Test__c tst = new Test__c();
        Map<String,String> paramsMap = RestContext.request.params;
        String bookId = paramsMap.get('Id');
        tst = [SELECT Id,Name,Testing__c FROM Test__c WHERE Id =:bookId];
        return tst;
    }
}