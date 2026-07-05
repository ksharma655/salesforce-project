public class clientSidePagination {
    /*-------------------------------------------------
    Name => KARAN SHARMA
    Class Name = clientSidePagination
    Start date => 20/03/2023
    ----------------------------------------------------*/

    /*---This method return list of sObject----*/

    @AuraEnabled
    public static List<PicklistWrapper> fetchObjects(){
        List<PicklistWrapper> objList = new List<PicklistWrapper>();
        for(Schema.SObjectType objType : Schema.getGlobalDescribe().values()){
            Schema.DescribeSObjectResult obj = objType.getDescribe();
            String name = obj.getName();
            if(obj.isAccessible() && obj.isQueryable() && obj.isCreateable() && obj.isUpdateable() && obj.isSearchable() && !name.containsIgnoreCase('share') && !name.containsIgnoreCase('tag') && !name.containsIgnoreCase('feed') && !name.containsIgnoreCase('history')){
                objList.add(new PicklistWrapper(obj.getLabel(),obj.getName(), ''));
            }
        }
        objList.sort();
        return objList;
    }

    /*----This method is used to return fields of selected object-----*/

    @AuraEnabled
    public static List<PicklistWrapper> fetchFields(String objName){
        List<PicklistWrapper> fieldList = new List<PicklistWrapper>();
        if(!String.isBlank(objName)){
            for(Schema.SObjectField field : Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap().values()){
                Schema.DescribeFieldResult flr = field.getDescribe();
                if(flr.isAccessible() && flr.isSortable()){
                    if(flr.isNameField()){
                        fieldList.add(new PicklistWrapper(flr.getLabel(),flr.getName(), 'name'));
                    }else{
                        fieldList.add(new PicklistWrapper(flr.getLabel(),flr.getName(), apexTypetoJSType.get(String.valueOf(flr.getType()))));
                    }
                }
            }
        }
        return fieldList;
    }

    /*-----This method is used to fetch the record of the selected object and fields-----*/

    @AuraEnabled
    public static List<sObject> fetchRecords(String objName, List<String> fieldList){
        List<SObject> objList = new List<SObject>();
        if(!String.isBlank(objName) && fieldList!= null && fieldList.size()>= 1){
            String query = ' SELECT '+ String.join(fieldList, ',')+ ' FROM '+objName + 'LIMIT 50000';
            System.debug('records are---->'+query);
            return Database.query(query);
        }
        return null; 
    }

    public class PicklistWrapper implements comparable{
        @AuraEnabled public String label;
        @AuraEnabled public String value;
        @AuraEnabled public String datatype;

        public PicklistWrapper(String label, String value, String datatype){
            this.label = label;
            this.value = value;
            this.datatype = datatype;
        }
    public Integer compareTo(object objToCompare){
        return label.compareTo(((PicklistWrapper)objToCompare).label);
    }
}
    public class ReturnWrapper{
        @AuraEnabled public List<sObject> records;
    }

    /*----Mapping of Apex to JS Type----*/

    public static Map<String,String> apexTypetoJSType = new Map<String, String>{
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