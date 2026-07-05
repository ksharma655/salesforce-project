public class DropBoxServiceClass {
    public static HttpResponse accessTokenServiceCall(String code, String clientId, String clientSecret, String redirectURI){
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        
        req.setEndpoint('https://api.dropboxapi.com/oauth2/token');   
        string bodyRequest = '';
        DropBox__mdt meta = [SELECT Appkey__c,AppSecrete__c,RedirectUrl__c FROM DropBox__mdt ];
        System.debug('meta data is-->'+meta);
        bodyRequest = 'code=' + EncodingUtil.urlEncode(code, 'UTF-8');
        bodyRequest+= '&client_id=' + EncodingUtil.urlEncode(clientId, 'UTF-8');
        bodyRequest+= '&client_secret=' + EncodingUtil.urlEncode(clientSecret, 'UTF-8');
        bodyRequest+= '&redirect_uri=' + EncodingUtil.urlEncode(redirectURI, 'UTF-8');
        bodyRequest+= '&grant_type=authorization_code';
        
        req.setBody(bodyRequest);    
        req.setHeader('Content-length', string.ValueOf(bodyRequest.length()));
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setMethod('POST');
        req.setTimeout(60*1000);
        
        HttpResponse res = h.send(req);
        return res;
    }

    /*public static HttpResponse filesFolderServiceCall(String accessToken, String path){
        //Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.dropboxapi.com/2/files/list_folder');
        req.setHeader('Authorization', 'Bearer ' + accessToken);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setTimeout(60*1000);
        req.setBody('{\"path\": \"'+ path +'\"}');
        //req.setBody('{\"path\": \"\"}');
        HttpResponse res = h.send(req);
        return res;
    }*/

    public static HttpResponse filesFolderServiceCall(String path, String accessToken){
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.dropboxapi.com/2/files/list_folder');
        req.setHeader('Authorization', 'Bearer ' + accessToken);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setTimeout(60*1000);
        req.setBody('{\"path\": \"'+ path +'\"}');
        HttpResponse res = h.send(req);
        return res;
    }
    public static HttpResponse createFolderServiceCall(String path){
        Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        String endPoint = 'https://api.dropboxapi.com/2/files/create_folder_v2';
        String body = '{"path": \"'+ path +'\","autorename": false}';
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setEndpoint(endpoint);
        req.setHeader('Authorization', 'Bearer '+intRec.AccessToken__c);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setBody(body);
        res = http.send(req);
        return res;
    }
    public static HttpResponse deleteFileFolderServiceCall(String path){
        Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        String endPoint = 'https://api.dropboxapi.com/2/files/delete_v2';
        String body = '{\"path\": \"'+ path +'\"}';
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setHeader('Authorization', 'Bearer '+intRec.AccessToken__c);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setBody(body);
        HttpResponse res = http.send(req);
        system.debug(res);
        return res;
    }
    public static HttpResponse downloadFileServiceCall(String path){
        Integration__c intRec = [SELECT Id, AccessToken__c FROM Integration__c WHERE Userinfo__c =: UserInfo.getUserId() AND RecordType.Name = 'DropBoxType' LIMIT 1];
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://api.dropboxapi.com/2/files/get_temporary_link');
        request.setHeader('Authorization', 'Bearer ' + intRec.AccessToken__c);
        request.setHeader('Content-Type', 'application/json');
        request.setBody('{\"path\": \"'+ path +'\"}');
        request.setMethod('POST');
        request.setTimeout(60*1000);

        HttpResponse response = new Http().send(request);
        return response;
    }
}