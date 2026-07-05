public with sharing class ClientSidePaginationController {
/**
 * This class works as a controller class for ClientSidePagination component
 * 
 
    /**
     * This method is used to return list of sObjects
     * @return  `List<ResponseWrapper>`
     */
    @AuraEnabled
    public static List<ResponseWrapper> fetchObjects() {
        List<ResponseWrapper> objectList = new List<ResponseWrapper>();
        for (Schema.SObjectType objType : Schema.getGlobalDescribe().values()) {
            Schema.DescribeSObjectResult obj = objType.getDescribe();
            String name = obj.getName();
            if (obj.isAccessible() && obj.isQueryable() && obj.isSearchable() && obj.isCreateable() && obj.isUpdateable() &&
                !name.containsIgnoreCase('history') && !name.containsIgnoreCase('feed') && !name.containsIgnoreCase('tag') && !name.containsIgnoreCase('share')) {
                objectList.add(new ResponseWrapper(obj.getLabel(), obj.getName(), ''));
            }
        }
        objectList.sort();
        return objectList;
    }

    /**
     * This method is used to fetch list of all the fields of and SObject
     * @param objName API name of the SObject that's fields to be fetched
     * @return        `List<ResponseWrapper>`
     */
    @AuraEnabled
    public static List<ResponseWrapper> fetchFields(String objName){
        List<ResponseWrapper> fieldList = new List<ResponseWrapper>();
        if (!String.isBlank(objName)) {
            for (Schema.SObjectField field : Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap().values()) {
                Schema.DescribeFieldResult r = field.getDescribe();
                if (r.isAccessible() && r.isSortable()) {
                    if (r.isNameField()) {
                        fieldList.add(new ResponseWrapper(r.getLabel(), r.getName(), 'name'));
                    } else {
                        fieldList.add(new ResponseWrapper(r.getLabel(), r.getName(), apexTypetoJSType.get(String.valueOf(r.getType()))));
                    }
                }
            }
        }
        return fieldList;
    }

    /**
     * This method is used to fetch records of and SObject
     * @param objName   API name of the SObject that's records to be fetched
     * @param fieldList List of fields to be selected while fetching the query
     * @return          `List<SObject>`
     */
    @AuraEnabled
    public static List<SObject> fetchRecords(String objName, List<String> fieldList) {
        List<SObject> objList = new List<SObject>();
        if (!String.isBlank(objName) && fieldList != null && fieldList.size() >= 1) {
            String query = 'SELECT ' + String.join(fieldList, ',') + ' FROM ' + objName + ' LIMIT 50000';
            return Database.query(query);
        }
        return null;
    }

    public class ResponseWrapper implements comparable{
        @AuraEnabled public String label;
        @AuraEnabled public String value;
        @AuraEnabled public String datatype;
        public ResponseWrapper(String label, String value, String datatype){
            this.label = label;
            this.value = value;
            this.datatype = datatype;
        }
        public Integer compareTo(Object objToCompare){
            return label.CompareTo(((ResponseWrapper)objToCompare).label);
        }
    }
    public class ReturnWrapper {
        @AuraEnabled public List<sObject> records;
    }

    /**
     * Mapping of Apex to JS types
     */
    public static Map<String, String> apexTypetoJSType = new Map<String, String> {
        'ADDRESS' => 'text',
        'ID' => 'text',
        'TEXTAREA' => 'text',
        'STRING' => 'text',
        'REFERENCE' => 'text',
        'PICKLIST' => 'text',
        'MULTIPICKLIST' => 'text',
        'DATE' => 'date',
        'DOUBLE' => 'number',
        'PERCENT' => 'percent',
        'PHONE' => 'phone',
        'URL' => 'url',
        'INTEGER' => 'number',
        'CURRENCY' => 'currency',
        'DATETIME' => 'date',
        'BOOLEAN' => 'text',
        'EMAIL' => 'email'
    };
    
}