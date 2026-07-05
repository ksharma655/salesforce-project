/*---Name--> Karan Sharma
     Class ---> SalesforceToSalesforceIntegration
     Date---> 27-03-2023 To 30-03-2023----*/

public with sharing class SalesforceToSalesforceIntegration {
    
    public static HTTPResponse response;

    /*----This method is used to get files----*/
    @AuraEnabled
    public static String getFiles() {
        id userId = UserInfo.getUserId();
        System.debug('user id is--->'+userId);
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:SalesforceIntegrationAccount/services/apexrest/Contact/');
        request.setMethod('GET');
        Http http = new Http();
        HTTPResponse response = http.send(request);
        String result = response.getBody();
        System.debug('result is--->'+result);
        return result;
    }
    /*----This method is used to Upload files----*/
    @AuraEnabled
    public static String uploadFile(String base64 , String filename) {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        Blob b = Blob.valueOf(base64);
        request = new HttpRequest();
        String body= '{"filename":'+'"'+filename+'"'+',"base64":'+'"'+base64+'"'+'}';
        request.setMethod('POST');
        request.setHeader('Content-Type','application/json');
        request.setEndpoint('callout:SalesforceIntegrationAccount/services/apexrest/Contact/');
        request.setBody(body);
        
        HTTPResponse response = http.send(request); 
        if(response.getBody()=='"success"'){
            id userId = UserInfo.getUserId();
            System.debug('user id is--->'+userId);
            User u = [select Id, contactId from User where id = : userId];
            id getContactId = u.contactId;
            Blob blobContent = EncodingUtil.base64Decode(base64);
            ContentVersion objCV = new ContentVersion(Title = fileName,PathOnClient = fileName,VersionData = blobContent);
            insert objCV;
            objCV = [SELECT ContentDocumentId FROM ContentVersion WHERE Id =: objCV.Id];
            
            String userProfileName = [SELECT Name FROM profile where id =: userinfo.getProfileId()].Name;
            ContentDocumentLink objCDL;
            if(userProfileName == 'System Administrator'){
                objCDL = new ContentDocumentLink(ContentDocumentId = objCV.ContentDocumentId,LinkedEntityId = '0055g00000GpKoqAAF',Visibility = 'AllUsers');
            }else{            
                objCDL = new ContentDocumentLink(ContentDocumentId = objCV.ContentDocumentId,LinkedEntityId = getContactId, Visibility = 'AllUsers');
            }
            upsert objCDL;
            return 'success';
        }
        else{
            return 'failure';
        }
    }
}