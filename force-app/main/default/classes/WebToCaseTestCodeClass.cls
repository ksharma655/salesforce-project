public class WebToCaseTestCodeClass {
    @AuraEnabled
    public static String assignUser(List<String> fields, List<String> values, List<String> crt) {
        If(fields == null || values == null || crt == null || fields.size() != values.size() || crt.size() <= 0) {
            return 'Invalid arguments passed. Please fill the correct details: ' + fields.toString() + ' Values: ' + values.toString() + ' Criteria: ' + crt.toString();
        }
        Set<String> criteria = new Set<String>(crt);
        PWE_Community__mdt suppMdt = PWE_Community__mdt.getInstance('Support_Page_Values');
        Group g = [SELECT ID, Name FROM Group WHERE Type='Regular' AND Name='Customer Case']?.get(0);
        GroupMember[] members = [SELECT Id, UserOrGroupId FROM GroupMember WHERE GroupId = :g.Id];
        List<String> vals = suppMdt.PWE_Community_Values__c.split(';');
        Case c = new Case();
        for(Integer i = 0;i < fields.size();i++) {
            c.put(fields[i], values[i]);
        }
        System.debug(c);
        insert c;
        Case insertedCase = [SELECT Id, OwnerId FROM Case WHERE Id = :c.Id];
        System.debug(insertedCase.OwnerId);
        for(Integer i = 0;i < 4;i++) {
            if(criteria.contains(vals[i])) {
                insertedCase.OwnerId = members[0].UserOrGroupId;
            }
        }
        System.debug(insertedCase);
        System.debug(insertedCase.OwnerId);
        for(Integer i = 4;i < vals.size();i++) {
            if(criteria.contains(vals[i])) {
                insertedCase.OwnerId = members[1].UserOrGroupId;
            }
        }
        System.debug(insertedCase);
        System.debug(insertedCase.OwnerId);
        update insertedCase;
        return 'Case inserted successfully';
    }
}