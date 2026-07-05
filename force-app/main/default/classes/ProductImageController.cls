public with sharing class ProductImageController {
    public class ProductImageData {
        @AuraEnabled public String imageUrl;
        @AuraEnabled public String productName;
    }

    @AuraEnabled(cacheable=true)
    public static ProductImageData getProductImageData(String productId) {
        ProductImageData imageData = new ProductImageData();
        try {
            List<ContentDocumentLink> documentLinks = [SELECT ContentDocumentId FROM ContentDocumentLink WHERE LinkedEntityId = :productId];
            
            List<ContentVersion> documentVersions = [SELECT  VersionData FROM ContentVersion WHERE ContentDocumentId = :documentLinks[0].Id];

            if (!documentVersions.isEmpty()) {
                ContentVersion documentVersion = documentVersions[0];
                imageData.imageUrl = URL.getSalesforceBaseUrl().toExternalForm() + '/sfc/servlet.shepherd/version/download/' + documentVersion.Id;
            }

            Product2 product = [SELECT Name FROM Product2 WHERE Id = :productId];
            imageData.productName = product.Name;
        } catch (Exception e) {
            System.debug('Error in getProductImageData method: ' + e.getMessage());
        }
        return imageData;
    }
}