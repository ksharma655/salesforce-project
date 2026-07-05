@Istest
public class MockClassDropbox implements HttpCalloutMock {

   public HttpResponse respond(HttpRequest req){
       HttpResponse res = new HttpResponse();
       String id = '12345';
       res.setHeader('Content-Type', 'application/x-www-form-urlencoded');
       System.debug('condition>>>>>>>>>>>'+req.getEndpoint());
       if(req.getEndpoint()=='https://api.dropboxapi.com/oauth2/token' ){
           System.debug('condition>>>>>>Called token');
           res.setBody('{"access_token": "accessToken","expires_in": 3599,"token_type": "bearer"}');
       }
       else if(req.getEndpoint()=='https://api.dropboxapi.com/2/files/list_folder'){
           //records
           System.debug('condition>>>>>>Called root');
            res.setBody('Success');
        }
        else if(req.getEndpoint()=='https://api.dropboxapi.com/2/files/get_temporary_link'){
            //fileDownload
            
            System.debug('condition>>>>>>Download');
            res.setBody('{"path":"'+id+'"}');
            
        }
        else if(req.getEndpoint()=='https://api.dropboxapi.com/2/files/create_folder_v2'){
            //create folder
            res.setBody('Folder Created');
        }
        else if(req.getEndpoint()=='https://api.dropboxapi.com/2/files/delete_v2'){
            res.setBody('delete');
        }
        else if(req.getEndpoint()=='https://content.dropboxapi.com/2/files/upload'){
            System.debug('Upload called for test');
            res.setBody('File Uploaded successfully');
        }
        res.setStatusCode(200);
        return res;
    }
}