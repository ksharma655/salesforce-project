public class Benken {
    @AuraEnabled//Method to get the List of All Objects
    public static Map<String, String> getAllObject(){
        
        Map<String,String> returnObjectMap = new Map<String,String>();
        
        //Schema.getGlobalDescribe() => return a Map of type Map<String, Schema.SObjectType>
        Map<String, Schema.SObjectType> objectMap = Schema.getGlobalDescribe();
        
        //get List of all sObject
        List<Schema.SObjectType> objectMapValues = objectMap.Values();
        System.debug('All Objects '+ objectMapValues);
        
        for(Schema.SObjectType objType : objectMapValues){
            returnObjectMap.put(objType.getDescribe().getName(),objType.getDescribe().getLabel());
        }
        System.debug('returnObjectMap---->'+returnObjectMap);
        if(returnObjectMap != null && returnObjectMap.size() > 0){
            
        }
        return returnObjectMap;   
    }
    @AuraEnabled
    public static Map<String, String> getAllfields(String objectName){
        System.debug('objName--->'+objectName);
        Map<String, String> allFieldsMap = new Map<String, String>();
        Map<String, Schema.SObjectType> objectMap = Schema.getGlobalDescribe();
        SobjectType objType = objectMap.get(objectName);
        System.debug('my object-->'+objectName);
        System.debug('my selected object is-->'+objType);
        Map<String, Schema.SObjectField> objTypeFields = objType.getDescribe().fields.getMap();
        System.debug('objTypeFields are---->'+objTypeFields);
        
        for(String fieldName : objTypeFields.keySet()){
            Schema.DisplayType fielddataType = objTypeFields.get(fieldName).getDescribe().getType();
            if(fielddataType == Schema.DisplayType.PICKLIST){
                allFieldsMap.put(objTypeFields.get(fieldName).getDescribe().getLabel(),objTypeFields.get(fieldName).getDescribe().getName());
                System.debug('picklist fields are-->'+allFieldsMap);  
            }
        }
        
        return allFieldsMap;
    }
    @AuraEnabled
    public static KanBanWrapper getLeadStatus(String objName, String selField){
        KanBanWrapper result = new KanBanWrapper();
        Map<String, List<sObject>> rowsrec = new Map<String, List<sObject>>();
        List<String> picklistValues = new List<String>();
        
        Map<String,Schema.SObjectField> objTypeFields = Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap();
        for (Schema.PicklistEntry picklistField : objTypeFields.get(selField).getDescribe().getPickListValues()) {
            picklistValues.add(picklistField.getValue());
        }
        List<String> recordFields =new List<String>{'name' , 'createdDate'};
            String query = 'SELECT Id, ';
        for(String fields : recordFields){
            query += fields + ' ,';
        }
        query += selField +' ,';
        query = query.removeEnd(',');
        query += ' FROM ' + objName;
        
        
        for(String pv : picklistValues){
            rowsrec.put(pv, Database.query('Select id, name, createddate from ' + objName + ' where ' + selField + ' = \'' + pv + '\''));
        }
        
        result.columns = picklistValues;
        result.rows = rowsrec;
        System.debug(result);
        return result;
    }
    @AuraEnabled
    public static String getUpdatePickListValue_Apex(Id recId, String selFld, String pickUpdatedValue) {
        system.debug(selFld+'---'+pickUpdatedValue);
        SObject sObjectRecord = recId.getSObjectType().newSObject(recId);
        sObjectRecord.put(selFld, pickUpdatedValue);
        update sObjectRecord;
        return 'Success';
    }
    
    public class KanBanWrapper {
        @AuraEnabled
        public List<String> columns {get; set;}
        @AuraEnabled
        public Map<String, List<sObject>> rows{get; set;}
    }
}