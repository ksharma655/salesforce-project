public with sharing class SalesforceToSalesforceIntegrationMock implements HttpCalloutMock{
    public HttpResponse respond(HttpRequest request) {
        HttpResponse response = new HttpResponse();
        response.setStatus('Error');
        response.setStatusCode(400);
        if (request.getMethod() == 'GET') {
                response.setStatus('Ok');
                response.setStatusCode(200);
                response.setBody(JSON.serialize(new List<Object>{
                    new Map<String, Object> {
                        'Id' => '503953209019876',
                        'Title' => 'hello.txt',
                        'FileType' => 'TEXT',
                        'ContentSize' => 890078
                    }
                }));
            
        }
        else if(request.getMethod() == 'POST') {
            Map<String, Object> m = (Map<String, Object>)JSON.deserializeUntyped(request.getBody());
            if (String.isBlank((String)m.get('title')) || String.isBlank((String)m.get('data')) || String.isBlank((String)m.get('path'))) {
                response.setStatus('Ok');
                response.setStatusCode(200);
                response.setBody(JSON.serialize(new Map<String, Object> {
                        'Id' => '503953209019876',
                        'Title' => 'hello.txt',
                        'FileType' => 'TEXT',
                        'ContentSize' => 890078
                    }));
            }
        }
        return response;
    }
}