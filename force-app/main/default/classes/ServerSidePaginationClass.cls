public with sharing class ServerSidePaginationClass {

    /*public class WrapperForFields{
        public string label{get;set;}
        public string name{get;set;}
    }*/

    @AuraEnabled
    public static Map<String,String> getObjectsList(){
        Map<String,String> objectMap = new Map<String,String>();
        Map<String,Schema.SObjectType> objectMapwithLabel = Schema.getGlobalDescribe();
        List<Schema.SObjectType> valuesObjectMap = objectMapwithLabel.values(); 
        for(String s : System.label.StandardObjectList.split(',')){
            objectMap.put(s.trim(),s.trim()); 
        }
        for(Schema.SObjectType obj : valuesObjectMap){
            if(obj.getDescribe().isCustom()){
            objectMap.put(obj.getDescribe().getLabel(),obj.getDescribe().getName());
            }
        }
        return objectMap;
    }

    @AuraEnabled
    public static Map<String,String> getFields(String selectedObject){
        Map<String,String> allFieldsMap = new Map<String,String>(); 
        Map<String, Schema.SObjectType> objectMap = Schema.getGlobalDescribe();
        SObjectType objType = objectMap.get(selectedObject);
        Map<String,Schema.SObjectField> objTypeFields = objType.getDescribe().fields.getMap();
        if(!objTypeFields.isEmpty()){
            for (String fieldName: objTypeFields.keySet()){
                allFieldsMap.put(objTypeFields.get(fieldName).getDescribe().getLabel(),objTypeFields.get(fieldName).getDescribe().getName());
            }
        }
        return allFieldsMap;
    }
    
    @AuraEnabled
    public static List<sObject> getRecordList(List<String> selectedFields , String selectedObjects){ 
        String query  = ' SELECT ' + String.join(selectedFields,  ', ') + ' FROM ' + selectedObjects;
        List <sObject> records = Database.query(query);
        return records;    
    }

    @AuraEnabled
    public static List<sObject> getSortedRecords(List<String> selectedFields , String selectedObjects, String sortField, String sortDir){   
        String query  = ' SELECT ' + String.join(selectedFields,  ', ') + ' FROM ' + selectedObjects + ' ORDER BY ' + sortField + ' '+ sortDir;
        List <sObject> records = Database.query(query);
        return records;  
    }        
}