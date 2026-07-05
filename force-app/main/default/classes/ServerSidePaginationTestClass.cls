@isTest
public class ServerSidePaginationTestClass {
	@isTest
    static void testGetObjectList(){
        Map<String,String> objMap = new Map<String,String>();
        test.startTest();
        objMap = ServerSidePagination.getAllObject();   
        List<String> objNames =  objMap.Values();
        test.stopTest();
        System.assertEquals(objNames.contains('Account'),true);
    }
    @isTest
    static void testGetFieldList(){
        Map<String,String> fldMap = new Map<String,String>();
        test.startTest();
        fldMap = ServerSidePagination.getAllfields('Account');
        List<String> fldNames = fldMap.Values();
        test.stopTest();
        System.assertEquals(fldNames.contains('Type'),true);
    }
    @isTest
    static void testFetchRecordList(){
        //List<ServerSidePagination.ReturnWrapper> accRec = new List<ServerSidePagination.ReturnWrapper>();
        List<String> fldList = new List<String>();
        
        fldList.add('Name');
       
        test.startTest();
        //fldList = ServerSidePagination.fetchRecords('Name');
        ServerSidePagination.fetchRecords('Account',fldList,1,10);
        List<String> fetchRec = new List<String>();
        test.stopTest();
        
    }
    
}