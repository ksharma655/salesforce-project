@isTest
private class KanBanViewTestClass{
    @isTest
    static void testGetObject(){
        Map<String,String> objMap = new Map<String,String>();
        test.startTest();
        objMap = KanBanView.getAllObject();   
        List<String> objNames =  objMap.Values();
        test.stopTest();
        System.assertEquals(objNames.contains('Account'),true);
    }
    @isTest
    static void testGetFields(){   
        Map<String,String> allFieldsMap = new Map<String,String>();
        test.startTest();
        allFieldsMap = KanBanView.getAllfields('Account');
        List<String> fieldsValues =  allFieldsMap.values(); 
        test.stopTest();
        System.assertEquals(fieldsValues.size(),12);
    }
    
    @isTest
    static void testGetRecords(){ 
        test.startTest();
        KanBanView.KanBanWrapper kw = KanBanView.getLeadStatus('Account','Industry');       
        System.assertEquals(kw.columns.contains('Apparel'),true);	
        kw = KanBanView.getLeadStatus('Account','Banking');
        System.assertEquals(kw.columns.contains('Banking'),true);
        test.stopTest();
    }
    
    @isTest
    static void testgetUpdatePickListValue_Apex(){ 
        List<Account> acntList = new List<Account>();
        acntList = TestDataFactorySerialContact.createAccounts(2);
        test.startTest();
        KanBanView.getUpdatePickListValue_Apex(acntList[0].id,'Type','Other');
        update acntList[0];
        test.stopTest();
        System.assertEquals(acntList[0].Type,null);	       
    }    
}