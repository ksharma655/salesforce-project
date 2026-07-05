@isTest
global class DropBoxCalloutMock implements HttpCalloutMock {
    global HttpResponse respond(HttpRequest req){
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type','application/json');
        res.setHeader('Authorization', 'Bearer ');
        //res.setBody();
        //res.setStatusCode(200);
        return res;
    }
}