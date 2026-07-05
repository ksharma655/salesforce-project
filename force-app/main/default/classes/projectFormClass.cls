public class projectFormClass {

    @AuraEnabled
    public static Map<String, Object> returnFieldValues() {
        Map<String, Object> result = new Map<String, Object>();

        PWE_Community__mdt suppMdt = PWE_Community__mdt.getInstance('Support_Page_Values');
        System.debug('instance is-->'+suppMdt);
        result.put('support_page_checkboxes', suppMdt.PWE_Community_Values__c);
        System.debug('result is-->'+result);
        return result;   
    }
    @AuraEnabled
    public static String assignUser(String payload, List<String> caseCriterias) {
        Map<String, String> caseMap = (Map<String, String>)JSON.deserialize(payload, Map<String, String>.class);
        System.debug('Case Record : ' + caseMap);

        List<String> firstQueueType = new List<String>{'Address Change', 
                                                       'Name/Tax ID/SSN Corrections', 
                                                       'W2/1099 Tax Form Data Corrections'};
        List<String> secondQueueType = new List<String>{'W2/1099 Downloads/Copies', 
                                                        'Crew & Talent Check Not Received', 
                                                        'Background Actor Check Not Received', 
                                                        'Employment Verification/Disability', 
                                                        'Earnings Report(for pay reconciliations & account'};
        List<String> groupNames = new List<String>{'Customer Case'};

        List<Group> groupList = [SELECT Id,Name FROM Group WHERE Name IN :groupNames];
        System.debug('group list is-->'+groupList);
        Map<String, Group> groupMap = new Map<String, Group>();
        for(Group gp: groupList) {
        
            groupMap.put(gp.Name, gp);
            System.debug('group map is-->');
        }

        List<Case> caseList = new List<Case>();
        for(String crt : caseCriterias) {
            System.debug('Case criterias are-->'+crt);
            Case caseRec = new Case();
            caseRec.SuppliedPhone = caseMap.get('Phone');
            caseRec.SuppliedEmail = caseMap.get('Email');
            caseRec.Origin = 'Email';
            caseRec.Status = 'New';
            caseRec.Subject = crt;
            caseRec.Description = crt;
            if(firstQueueType.contains(crt)) {
                caseRec.OwnerId = groupMap.get('Customer Case').Id;
            }
            else if(secondQueueType.contains(crt)) {
                caseRec.OwnerId = UserInfo.getUserId();
            }
            caseList.add(caseRec);
            System.debug('case list is-->'+caseList);
        }
        insert caseList;
        return 'Case inserted successfully';
    }
}