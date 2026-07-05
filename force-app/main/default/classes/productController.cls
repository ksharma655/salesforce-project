public with sharing class productController implements Database.Batchable<Product2> {
    String csvBody;

    public ProductController(String csvBody) {
        system.debug('csv body is-->'+csvBody);
        this.csvBody = csvBody;
        
    }

    public Iterable<Product2> start(Database.BatchableContext context) {
        System.debug('in start');
        //return Database.getQueryLocator('');
        
        List<Product2> products = new List<Product2>();
        String[] csvLines = csvBody.split('\n');
        for(Integer i = 0; i < csvLines.size(); i++){
            String[] csvFields = csvLines[i].split(',');
            Product2 prd = new Product2();
            prd.Name = csvFields[0];
            prd.ProductCode = csvFields[1];
            prd.Description = csvFields[2];
            prd.Family = csvFields[3];
            prd.IsActive = true;
            products.add(prd);
        }
        return products;
    }

    public void execute(Database.BatchableContext context, List<Product2> products) {
        System.debug('in execute');
        
        insert products;
    }

    public void finish(Database.BatchableContext context) {
        System.debug('finished');
    }
}