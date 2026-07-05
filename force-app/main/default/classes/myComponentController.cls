/*********************************************************
Name -> Karan Sharma
Description -> Pagination Assignment
Date -> 
*********************************************************/


public class myComponentController {
    
    public List<Sobject> dynamicQuery {get;set;}                                   // Used for get all the sobject             
    public  String componentObject {get;set;}                                      //Used for call the object
    public List<String> selectedFields {get;set;}                                  //Used for select the fields 
    public ApexPages.StandardSetController ssc {get;set;}                          //Used to create list of controllers
    public String query{get;set;}                                                  //used for making query
    public String qu{get;set;}                                                     //used for alphabetical filter
    public List<SelectOption> paginationSizeOptions {get;set;}                     //Used for set page size of fields records
    public Integer Size {get;set;}                                                 //Used to give the size of page for showing in starting
    public List<String> Dictionary{get;set;}                                       //Used for showing alphabet sorting of record
    public List<WrapperObject> wrapObjectList{get;set;}                            //Used for maintaining the checkbox  
    public Set<Id> selID{get;set;}                                                 //
    public String selectedAlphabet{get;set;}                                       //used for select the alphabet
    public String recordId{get;set;}                                               //
    public String csv{get;set;}
    public Map<id,Boolean> m = new Map<id,boolean>();
    public myComponentController(){
        dynamicQuery = new List<Sobject>();
        wrapObjectList = new List<WrapperObject>();
        selID = new Set<Id>();
        csv = '';
        Dictionary = new List<String>{'A','|','B','|','C','|','D','|','E','|','F','|','G','|','H','|','I','|','J','|','K','|','L','|','M','|','N','|','O','|','P','|','Q','|','R','|','S','|','T','|','U','|','V','|','W','|','X','|','Y','|','Z','|','All','|','Other'};
        
        paginationSizeOptions = new List<SelectOption>();
        paginationSizeOptions.add(new SelectOption('5','5'));
        paginationSizeOptions.add(new SelectOption('10','10'));
        paginationSizeOptions.add(new SelectOption('20','20'));
        paginationSizeOptions.add(new SelectOption('50','50'));
        paginationSizeOptions.add(new SelectOption('100','100'));
    }
    public void doinit(){                                             
        Size = 5;
        query = 'SELECT ';
        for(Integer i=0;i<selectedFields.size();i++){
            query += selectedFields[i];
            if(i==selectedFields.size()-1){
                break;
            }                
            query += ' ,';
        }
        query += ' FROM '+componentObject;
        System.debug('query-------->'+query);
        System.debug('ssc-------->'+Database.Query(query));
        //dynamicQuery = Database.Query(query);
        System.debug('dynamicQuery'+dynamicQuery);
        ssc = new ApexPages.StandardSetController(Database.getQueryLocator(query));//Represent the record set returned by Database.getQueryLocator. 
        ssc.setPageSize(Size);
        dynamicQuery = ssc.getRecords();
        for(Sobject wp : dynamicQuery){
            wrapObjectList.add(new WrapperObject(wp,false));           
        }
        
    }
    
    public void recordLimit(){                                            //Method for showing the page record Limit
        System.debug('Size----->'+Size);
        ssc.setPageSize(Size);
        dynamicQuery = ssc.getRecords();
        wrapObjectList.clear();
        for(SObject so : dynamicQuery){
            wrapObjectList.add(new WrapperObject(so,false));
        }
    }
    public void first(){                                                  //Method for showing first page
        ssc.first();
        dynamicQuery = ssc.getRecords();
         wrapObjectList.clear();
        for(Sobject wp : dynamicQuery){
            if(selID.contains(wp.Id)){
            wrapObjectList.add(new WrapperObject(wp,true)); 
            }else{
                wrapObjectList.add(new WrapperObject(wp,false)); 
            }                   
        }
    }
    public void previous(){                                                //Method for showing the previous record page
        ssc.previous();
        dynamicQuery = ssc.getRecords();
         wrapObjectList.clear();
        for(Sobject wp : dynamicQuery){
            if(selID.contains(wp.Id)){
            wrapObjectList.add(new WrapperObject(wp,true)); 
            }else{
                wrapObjectList.add(new WrapperObject(wp,false)); 
            }                    
        }
    }
    
    public void next(){                                                    //Method for showing next page of records
        ssc.next();
        dynamicQuery = ssc.getRecords();
        wrapObjectList.clear();
        System.debug('selID'+selID);
        for(Sobject wp : dynamicQuery){
            System.debug('record Id '+wp.Id);
            System.debug(selID.contains(wp.Id));
            if(selID.contains(wp.Id)){
            wrapObjectList.add(new WrapperObject(wp,true)); 
            }else{
                wrapObjectList.add(new WrapperObject(wp,false)); 
            }
            
        }
    }
    
    public void last(){                                                    //Method for showing last page of record
        ssc.last();
        dynamicQuery = ssc.getRecords();
        wrapObjectList.clear();
        for(Sobject wp : dynamicQuery){
             if(selID.contains(wp.Id)){
            wrapObjectList.add(new WrapperObject(wp,true)); 
            }else{
                wrapObjectList.add(new WrapperObject(wp,false)); 
            }           
        }
    }
    //This is wrapper class and it will show the Sobject and Boolean value.
    public class WrapperObject{
        public  Sobject rec{get;set;}
        public Boolean selected{get;set;}
        
        public WrapperObject(Sobject rec,Boolean selected)                 //Parameterized constructor of Wrapper class
        {
            this.rec = rec;
            this.selected = selected;
        }
     }
    
    public void alphabeticalFilter(){
        if(selectedAlphabet == 'all'){
            qu = query;
            ssc = new ApexPages.StandardSetController(Database.getQueryLocator(qu));
            System.debug(query);
        }
        else{
            qu = query +' WHERE name Like\''+selectedAlphabet+'%\'';
            ssc = new ApexPages.StandardSetController(Database.getQueryLocator(query));
            System.debug(query);
        }
        dynamicQuery = ssc.getRecords();
        wrapObjectList.clear();
        for(Sobject so : dynamicQuery){
            wrapObjectList.add(new WrapperObject(so,false));
        }
    }
    
    public void selectedBox(){
       String recId =  Apexpages.currentPage().getParameters().get('recordId');
       String check = Apexpages.currentPage().getParameters().get('isChecked');
        if(check == 'true')
        {
         selID.add(recId);   
        }else{
            selID.remove(recId);
        }				
    }
    
    public PageReference newRecord(){                                              //Method for creating new record
        String myrec = Schema.getGlobalDescribe().get(componentObject).getDescribe().getKeyPrefix();
        	return new PageReference('/'+myrec+'/e');
    }
    public void deleteSelected(){                                         //Method for delete Selected records 
        
    }
   /*public void downloadCsv(){
        csvString = String.join(selectedFields,',')+ '\\n';	//terableObj, separator
        
        for(WrapperClass sobj : wrapObjectList){
            //sObject sob = sobj.rec;
            for(Integer i=0;i<selectedFields.size();i++){
                csvString += sob.get(selectedFields[i])+',';
                
            }
            csvString = csvString + '\\n';
        }
        System.debug(csvString);
    }*/
    
    public PageReference editRecord(){                                    //Method for edit record
        String url = url.getSalesforceBaseUrl().toExternalForm();
        System.debug(url);
        PageReference pg = new pageReference(url + '/'+ recordId +'/e?retURL');
        pg.setRedirect(true);
        return pg;       
    }
    public void deleteRecord(){                                            //Method for delete Record
        Database.delete(recordId);
        doinit();
    }
}