public class DropBoxClass {
    @AuraEnabled
    public static void dropAuth() {
        //Authenticating
        System.debug('----Auth Called----');
        PageReference pg = new PageReference('https://www.dropbox.com/1/oauth2/authorize?response_type=code&token_access_type=offline&client_id=blx3uchz12ntnrq&redirect_uri=https://briskminds-5f-dev-ed.my.site.com/customlogin/s/dropbox');
        Aura.redirect(pg);
    }

    @AuraEnabled
    public static string storedAccessToken(){
        List<Integration__c> dropBoxRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        System.debug('Dropbox record is-->'+dropBoxRec);
        if(!dropBoxRec.isEmpty()) {
            System.debug('----show----');
            return dropBoxRec[0].AccessToken__c;    
        }
        return null;
    }
    
    @AuraEnabled
    public static String getAccessToken(String code) {
          System.debug('code is-->'+code);
        //System.debug('client id is-->'+clientId);
        //System.debug('client secreat is-->'+clientSecret);
        //System.debug('redirect uri is-->'+redirectURI);
        
        DropBox__mdt meta = [SELECT Appkey__c, AppSecrete__c, RedirectUrl__c FROM DropBox__mdt LIMIT 1];
        System.debug('Dropbox metadata is-->'+meta);
     
        HttpResponse res = DropBoxServiceClass.accessTokenServiceCall(code, meta.Appkey__c, meta.AppSecrete__c, meta.RedirectUrl__c);
        System.debug('response is-->'+res);
        Map<String, String> jsonValues = getparseJSONToMap(res.getBody());
        
        if(!jsonValues.containsKey('error')) {
            String accessToken = jsonValues.get('access_token'); 
            System.debug('only access token-->'+accessToken);
            List<Integration__c> dropBoxRecList = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
            
            Id dropBoxRecTypeId = Schema.SObjectType.Integration__c.getRecordTypeInfosByName().get('DropBoxType').getRecordTypeId();
            System.debug('record type id is-->'+dropBoxRecTypeId);
            if(accessToken != null) {
                if(dropBoxRecList.isEmpty()) {
                    Integration__c dbRec = new Integration__c();
                    dbRec.Userinfo__c = UserInfo.getUserId();
                    dbRec.RecordTypeId = dropBoxRecTypeId;
                    dbRec.AccessToken__c = accessToken;
                    dbRec.Name = UserInfo.getUserName();
                    dropBoxRecList.add(dbRec);
                }
                else {
                    dropBoxRecList[0].AccessToken__c = accessToken;
                }
                upsert dropBoxRecList;
            }
        }
        return res.getBody();
    }
    
    @AuraEnabled
    public static Object getFilesAndFolder(String path, String accessToken) { 
        HttpResponse res = DropBoxServiceClass.filesFolderServiceCall(path, accessToken);
        System.debug('record is--->'+res);
        Map<String,Object> rawObj = (Map<String,Object>) JSON.deserializeUntyped(res.getBody());
        System.debug('records show is--->'+res);
        
        if(rawObj.containsKey('error') && rawObj.get('error') == 'invalid_grant'){
            return 'error';
        }
        return rawObj.get('entries');
    }
    
    @AuraEnabled
    public static String createFolder(String path){
        
        HttpResponse res = DropBoxServiceClass.createFolderServiceCall(path);
        return res.getBody();
    }

    @AuraEnabled
    public static String deleteFileFolder(String path){
        
        HttpResponse res = DropBoxServiceClass.deleteFileFolderServiceCall(path);
        return res.getBody();
    }

    @AuraEnabled
    public static String downloadFile(String path) {
        
        HttpResponse response = DropBoxServiceClass.downloadFileServiceCall(path);
        return response.getBody();
    }

    /*@AuraEnabled
    public static String uploadFile(String path ,String file){
        Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        Blob fileEncode = EncodingUtil.base64Decode(file);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setMethod('POST');
        request.setEndpoint('https://content.dropboxapi.com/2/files/upload');
        request.setHeader('Content-Type','Application/octet-stream');
        request.setHeader('Dropbox-API-Arg','{\"path\": \"'+path+'\",\"mode\": \"add\",\"autorename\":true,\"mute\":false,\"strict_conflict\":true}');
        request.setHeader('Authorization', 'Bearer ' + intRec.AccessToken__c);
        request.setBodyAsBlob(fileEncode);
        HttpResponse response = http.send(request);
        System.debug(response);
        return response.getBody();
    }*/

    @AuraEnabled
    public static String uploadFileFolders(String attachmentId ,String attachmentName, String parentPath){
        Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        List<ContentVersion> cvFile = [SELECT VersionData,FileType,ContentDocumentId,Title FROM ContentVersion WHERE ContentDocumentId =: attachmentId];
        blob file = cvFile[0].VersionData;
        String bodyEncoded = EncodingUtil.base64Encode(file);
        blob bodyEncoded2 = EncodingUtil.base64Decode(bodyEncoded);
        
        String path = parentPath + '/' + attachmentName;
        //Blob fileEncode = EncodingUtil.base64Decode(file);
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setMethod('POST');
        request.setEndpoint('https://content.dropboxapi.com/2/files/upload');
        request.setHeader('Content-Type','Application/octet-stream');
        request.setHeader('Dropbox-API-Arg','{\"path\": \"'+path+'\",\"mode\": \"add\",\"autorename\":true,\"mute\":false,\"strict_conflict\":true}');
        request.setHeader('Authorization', 'Bearer ' + intRec.AccessToken__c);
        request.setBodyAsBlob(bodyEncoded2);
        HttpResponse response = http.send(request);
        System.debug(response);
        System.debug('upload is-->'+response.getBody());
        return response.getBody();
    }

    public static Map<String, String> getparseJSONToMap(String JSONValue){
        JSONParser parser = JSON.createParser(JSONValue);
        Map<String, String> jsonMap = new Map<String, String>();
        String keyValue = '';
        String tempValue = '';
        while (parser.nextToken() != null) {
            if(parser.getCurrentToken() == JSONToken.FIELD_NAME){
                keyValue = parser.getText();
                parser.nextToken();
                tempValue = parser.getText();
                jsonMap.put(keyValue, tempValue);            
            }
        }
        return jsonMap;
    }
}