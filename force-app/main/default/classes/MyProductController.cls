public  class MyProductController{
@AuraEnabled
public static List<ProductWrapperList> getProductsAndFiles() {
    
    
    //List<Product2> products = [SELECT Id, Name, Description, (SELECT Id, ContentDocumentId, ContentDocument.Title, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLinks) FROM Product2];
    List<Product2> products = [SELECT Id, Name, Description, Product_Price__c, Quantity__c, ProductCode, (SELECT Id, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLinks) FROM Product2];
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