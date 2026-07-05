public class ServerSidePagination {
    @AuraEnabled//Method to get the List of All Objects
    public static Map<String, String> getAllObject(){
        
        Map<String,String> returnObjectMap = new Map<String,String>();
        
        //Schema.getGlobalDescribe() => return a Map of type Map<String, Schema.SObjectType>
        Map<String, Schema.SObjectType> objectMap = Schema.getGlobalDescribe();
        
        //get List of all sObject
        List<Schema.SObjectType> objectMapValues = objectMap.Values();
        System.debug('All Objects '+ objectMapValues);
        
        //prepare a Map to send Data from Server to Client Side
        
        for(Schema.SObjectType objType : objectMapValues){
            //String key = objType.getDescribe().getName();
            //String value = objType.getDescribe().getLabel();
            returnObjectMap.put(objType.getDescribe().getName(),objType.getDescribe().getLabel());
        }
        System.debug('returnObjectMap---->'+returnObjectMap);
        if(returnObjectMap != null && returnObjectMap.size() > 0){
            //return returnObjectMap;
        }
        return returnObjectMap;   
    }
    
    @AuraEnabled //Method to get all the fields of a particular Object
    public static Map<String, String> getAllfields(String objectName){
        Map<String, String> returnFieldMap = new Map<String, String>();
        
        Map<String, Schema.SObjectType> objectMap = Schema.getGlobalDescribe();
        SObjectType objType = objectMap.get(objectName);
        
        // Map of fields with api name and Api name as value
        Map<String,Schema.SObjectField> objTypeFields = objType.getDescribe().fields.getMap();
        if(!objTypeFields.isEmpty()){
            for (Schema.SObjectField field: objTypeFields.values()) {
                //String showfieldName = field.getDescribe().getLabel();
                //String showfieldLabel = field.getDescribe().getName();
                //getting labels of the fields
                returnFieldMap.put(field.getDescribe().getName(),field.getDescribe().getLabel());
            }
        }
        System.debug('allFields---->'+returnFieldMap);
        return returnFieldMap;
    }

    @AuraEnabled//Method to get records of selected object and field
    public static ReturnWrapper fetchRecords(String selectedObjects, List<String> selectedFields, Integer pageNumber, Integer recordSize) {
       
            //System.debug('fetchRecords are--->');
            ReturnWrapper ret = new ReturnWrapper();
            if(String.isNotBlank(selectedObjects) && selectedFields != null){
                Integer offset = (pageNumber - 1) * recordSize;
                String query = 'SELECT ' + String.join(selectedFields, ',') + ' FROM '+selectedObjects + ' LIMIT '+recordSize+' OFFSET '+offset;
                ret.records = Database.query(query);
                String countQuery = 'Select count() FROM '+ selectedObjects;
                System.debug('countquery is--->'+countQuery);
                ret.totalRecords = Database.countQuery(countQuery);
                System.debug('my total record is-->'+ret.totalRecords);
            }
            return ret;
        
        }    
    
     public class ReturnWrapper {
        @AuraEnabled public List<sObject> records;
        @AuraEnabled public Integer totalRecords;
    }   
}