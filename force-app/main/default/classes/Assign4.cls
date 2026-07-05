public class Assign4 {
    //public List<Opportunity> opList{get;set;}
    
    //public Assign4(){
        //opList = new List<Opportunity>
            
   // }
    public ApexPages.StandardSetController setCon {
        get {
            if(setCon == null) {                
                setCon = new ApexPages.StandardSetController(Database.getQueryLocator(
                      [select id,Name,Amount,StageName,CloseDate,LastModifiedDate FROM Opportunity]));
                
            }            
            return setCon;
        }
        set;
	}
    public List<Opportunity> getOpportunity(){
        return (List<opportunity>) setCon.getRecords();
    }
    
    public Integer getPageNumber(){
        Integer p = setCon.getPageNumber();
        return p;
    }
    
    public Integer getResultSize(){
        Integer p = setCon.getResultSize();
        return p;
    }
    public Integer getPageSize(){
        Integer p = setCon.getPageSize();
        return p;
    }
    public PageReference previous(){
        Integer p = setCon.getPageNumber();
        
        if(hasPrevious){
            setCon.setPageNumber(p-1);
          
            }
            return null;
        }
    public Boolean hasPrevious{
        get {
            return setCon.getHasPrevious();
        }
    }
    public void first(){
        setCon.setPageNumber(1);
    }
    public PageReference next(){
        Integer p = setCon.getPageNumber();
        
        if(hasNext){
            setCon.setPageNumber(p+1);
        }
        return null;
    }
    public Boolean hasNext{
        get{
            return setCon.getHasNext();
        }
    }
    public void last(){
        Integer l = 1+(setCon.getResultSize()/setCon.getPageSize());
        setCon.setPageNumber(l);
    }
    public Integer getSize(){
        Integer sz = setCon.getPageSize();
        return sz;
    }
    public void setSize(Integer sz){
        System.debug(sz);
        setCon.setpageSize(sz);
    }
    public String getViewrecords(){
        String view = 'All records';
        return view;
    }
    public void setviewrecords(String v){
        String view = v;
    }
 }