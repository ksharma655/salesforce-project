public with sharing class AssignmentPaginationClass {
    @AuraEnabled
    public static list<Contact> fetchContactss() {
        List<Contact> lstCon = new List<Contact>();
        for(Contact con : [SELECT Id,Name,Email,Phone,Title FROM Contact LIMIT 20]){
            lstCon.add(con);
        }
        return lstCon;
    }
}