public class GoogleDriveServiceClass {
    public static HttpResponse filesFolderServiceCall(String id, String accessToken){
        System.debug('access token--->'+accessToken);
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://www.googleapis.com/drive/v3/files?q="' + id + '"%20in%20parents&fields=*');
        req.setHeader('Authorization', 'Bearer ' + accessToken);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('GET');
        req.setTimeout(60*1000);
    
        HttpResponse res = h.send(req);
        System.debug('files and folder response is-->'+res);
        return res;
    }

    public static HttpResponse createFolderServiceCall(String id, String accessToken,String fldName){
        
        String endPoint = 'https://www.googleapis.com/drive/v2/files/';
        String body = '{'+'"title": "'+fldName+'",'+'"mimeType": "application/vnd.google-apps.folder",'+'"parents":[{"kind": "drive#fileLink","id": "'+id+'"}]'+'}';
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setEndpoint(endpoint);
        req.setHeader('Authorization', 'Bearer '+ accessToken);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setBody(body);
        res = http.send(req);
        return res;
    }

   public static HttpResponse deleteFileFolderServiceCall(String id, String accessToken){
        
        String endPoint = 'https://www.googleapis.com/drive/v3/files/'+id;
        //String body = '{\"id\": \"'+ id +'\"}';
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setHeader('Authorization', 'Bearer '+ accessToken);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('DELETE');
        //req.setBody(body);
        HttpResponse res = http.send(req);
        system.debug(res);
        return res;
    }
}