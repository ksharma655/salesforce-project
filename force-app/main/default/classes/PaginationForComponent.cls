public class PaginationForComponent {
    public PaginationForComponent(){
    allContactList = new list<wrapper>();
    myOrder = 'desc';
    sortField='name';
    PageNumber = 1;
    alphabet = new list<string>{'A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','Others','All'};
    RecordsPerPageslist = 10;
    System.debug('constructor called');
    csv='';
  }
  Boolean lstNamePresent=false;
  public String objName{get;set;}
  public String fieldNames{get;set;}
  list<sObject> con = new list<sObject>();
  public String alphaSearchConct{get;set;}
  public string msg {get;set;}
  public Map<id,Boolean> m = new Map<id,boolean>(); 
  list<sObject> sortedList;
  public String myOrder{get;set;}                 // Ascending or Descending order of sorting
  public String sortField{get;set;}               // Field by which sorting should be done
  public boolean selectAll{get;set;}
  public list<String> alphabet{get;set;}
  public list<sObject> cont;
  public list<wrapper> allContactList{get;set;}
  public list<wrapper> ct = new list<wrapper>();
  public list<String> query;
  public String csv{get;set;}
  public Integer RecordsPerPageslist{get;set;}
  public Integer PageNumber{get;set;}  
  public ApexPages.StandardSetController stdSetController{            //Instantiating a standard set controller
    get{
        if(stdSetController==null){
            //con = Database.query('SELECT '+ fieldNames+' FROM '+ objName );//del it from here update con from script n return allContactList by filling it from there only
            System.debug('con in ssc is : ' + con);
            stdSetController = new ApexPages.StandardSetController(con);
        }
        stdSetController.setPageSize(RecordsPerPageslist);        //Limiting Number of records to be displayed per page 
        System.debug('stdSetController called and fieldNames are : ' + allContactList);
        return stdSetController;   
    }
    set;
  }
  public void SelectedListContacts(){         // Select contacts and save them in a map  
    for(wrapper wc:allContactList){
        m.put(wc.con.id,wc.isSelected);
        if(wc.isSelected==false){
            selectAll=false;
         }
    }
  }
  public void SelectedAllContacts(){          //To select all contacts in a page
    System.debug(selectAll);
    allContactList.clear();
    for(sObject c:(list<sObject>)stdSetController.getRecords()){
        allContactList.add(new wrapper(c));
    }
    if(selectAll==true){
        for(wrapper wc:allContactList){
            m.put(wc.con.id,wc.isSelected=true);
    }
   }
    else{
      for(wrapper wc:allContactList)
          m.put(wc.con.id,wc.isSelected=false);
   }
  }
  public String[] getqueryList(){
    query = fieldNames.split(',');
    for(String s:query){
      if(s=='lastname'){
        lstNamePresent=true;
      }
  }
 return null;
}
  public list<wrapper> getWrapperContacts(){      //List of wrapper class to display in table
    return allContactList;
  }

  public Integer stdSize(){
    Integer i = stdSetController.getRecords().size();
    return i;
  }

  public void docReady(){
    con = Database.query('SELECT '+ fieldNames+' FROM '+ objName );
    System.debug('docReady con is ' + con);
    for(sObject c:(list<sObject>)stdSetController.getRecords())
          allContactList.add(new wrapper(c));
    System.debug('docReady allContactList is ' + allContactList);
  }

public void submit() {
    Set<id> ids = new set<id>();
    for(id i:m.keySet()){
        if(m.get(i)==true){ 
        ids.add(i);
        }
    }
    String queryStr = 'SELECT ' + fieldNames + ' FROM ' + objName + ' WHERE id IN :ids';
    sObject[] c = Database.query(queryStr);
    String temp = '';
    for(Integer i=0;i<c.size();i++){
    for(String s: query){
       temp = String.valueOf((c[i].get(s)));
       // System.debug('before escape csv temp is ' + temp);
        if(temp!=null){
            temp = temp.escapeCsv();}
       // System.debug('temp after escapeCsv() is ' + temp);
        csv += temp;
       // System.debug('str is '+str);
        csv += ', ';
    }
  }
}
// To convert to CSV file
 
public String getgenerateCSV() {
  System.debug('csv is :' + csv);
  return csv;
}
/*public String[] getqueries(){
  System.debug(csvQuery);
  return csvQuery;
}*/
  public class wrapper{
    public boolean isSelected{get;set;}  
    public sObject con{get;set;}  
    public   wrapper(sObject con){
            //System.debug('constructor of wrapper class called ');
            isSelected = false;
            this.con = con;
        }
  }
}