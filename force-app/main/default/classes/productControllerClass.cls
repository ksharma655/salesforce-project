public  class productControllerClass{

    @AuraEnabled
    public static void uploadFile(String csvBody) {
        System.debug('csv is-->'+csvBody);
        ProductController uploader = new ProductController(csvBody);
        Database.executeBatch(uploader);
}


    /*@AuraEnabled
    public static Messaging.SendEmailResult sendEmail(List<String> emailList, String whatId, String senderName){

        List<EmailTemplate> templateList = new List<EmailTemplate>([SELECT Id, DeveloperName 
                                                                    FROM EmailTemplate 
                                                                    WHERE DeveloperName = 'Product_Wishlist'
                                                                    AND isActive = TRUE
                                                                    LIMIT 1]);
        if(templateList.isEmpty()){
            return null;
        }

        Messaging.SingleEmailMessage email = Messaging.renderStoredEmailTemplate(templateList[0].Id, null, whatId);

        String emailSubject = email.getSubject();
        String emailTextBody = email.getPlainTextBody();
        email.setSenderDisplayName(senderName);  
        email.setToAddresses(emailList);
        email.setSubject(emailSubject);
        email.setPlainTextBody(emailTextBody);
        email.saveAsActivity = false;

        Messaging.SendEmailResult[] r = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});
        return r[0];
    }*/

    @AuraEnabled
    public static void SendEmailTemplateWithTemplate(List<String> emailList,Id whatId) {
        System.debug('email is-->'+emailList);
        System.debug('product info  is-->'+whatId);
        EmailTemplate emailTemp = [Select id, Subject, Body From EmailTemplate Where DeveloperName = 'Product_Wishlist' LIMIT 1];
        //Contact con = [Select Id, Email from Contact where LastName = 'Test'];

        Messaging.SingleEmailMessage email = Messaging.renderStoredEmailTemplate(emailTemp.Id ,null, whatId);
        System.debug('email template is-->'+emailTemp);
        //Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        email.setSubject('Product Details');
        email.setToAddresses(emailList);
        //mail.setHtmlBody(productInfo);
        //mail.setTemplateId(emailTemp.Id);
       
        Messaging.SendEmailResult[] results = Messaging.sendEmail(
                                 new Messaging.SingleEmailMessage[] { email });
        
    }
    /*@AuraEnabled
    public static void SendEmail(List<String> EmailList, String productInfo){
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        System.debug('email is-->'+EmailList);
        System.debug('product info  is-->'+productInfo);
        mail.setToAddresses(EmailList);
        mail.setSubject('Product Details are below');
        mail.setPlainTextBody('');
        mail.setHtmlBody(productInfo);
        
        Messaging.SendEmailResult[] results = Messaging.sendEmail(
                                 new Messaging.SingleEmailMessage[] { mail });
    }*/

    @AuraEnabled
    public static void imageRecord(String imgName,Id recId){
        Customers__c newRec = new Customers__c();
        //newRec.recId = 
        newRec.Name = imgName;
        newRec.Image_id__c = recId;
        insert newRec;

    }
    @AuraEnabled
    public static void imageDeleteRecord(Id recId){
        Customers__c newRec;
        newRec = [SELECT Id,Name FROM Customers__c WHERE Image_id__c =: recId LIMIT 1];
        //newRec.recId = 
        delete newRec;
         
    }

    @AuraEnabled
    public static Product2 getSelectedProductDetail(Id recId) {
        Product2 prdList = new Product2();
        prdList = [SELECT Id, Name, Description, Product_Price__c, Quantity__c, ProductCode, Family, (SELECT Id, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLinks) FROM Product2 WHERE Id=:recId LIMIT 1];
        return prdList ;
    }

    @AuraEnabled
    public static List<ProductWrapperList> getProductsAndFiles() {
        
        //List<Product2> products = [SELECT Id, Name, Description, (SELECT Id, ContentDocumentId, ContentDocument.Title, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLinks) FROM Product2];
        List<Product2> products = [SELECT Id, Name, Description, Product_Price__c, Quantity__c, ProductCode, Family, (SELECT Id, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLinks) FROM Product2 WHERE Family != NULL];
        System.debug('products are-->'+products);
        List<ProductWrapperList> wrapperList = new List<ProductWrapperList>();
        for (Product2 product : products) {
            if(!product.ContentDocumentLinks.isEmpty()) {
                List<LinkWrapper> links = new List<LinkWrapper>();
                for(ContentDocumentLink link : product.ContentDocumentLinks) {
                    String imageLink = '/sfc/servlet.shepherd/version/download/' + link.ContentDocument.LatestPublishedVersionId;
                    String imageId = link.ContentDocument.LatestPublishedVersionId;
                    links.add(new LinkWrapper(imageLink, imageId));
                }
                wrapperList.add(new ProductWrapperList(product, links));
            }
        }
        
        return wrapperList;
    }
    
        public class ProductWrapperList {
            @AuraEnabled public Product2 product;
            @AuraEnabled public List<LinkWrapper> filesPreviewURLs;
            
            public ProductWrapperList(Product2 product, List<LinkWrapper> filesPreviewURLs) {
                this.product = product;
                this.filesPreviewURLs = filesPreviewURLs;
            }
        }
    
        public class LinkWrapper {
            @AuraEnabled public string link;
            @AuraEnabled public string imageId;
    
            public LinkWrapper(String link, String imageId) {
                this.link = link;
                this.imageId = imageId;
            }
        }
    }