public class PaginationController {

    public String  selectedField{get;set;}                                   //Used for showing the selected field
    public String selectedObject{get;set;}                                   //used for showing the selected object
    public List<SelectOption> fieldshow{get;set;}                            //used for showing the selectOption fields that are selected
    public List<SelectOption> objects{get;set;}                              //used for displaying the selectOption type object
    public List<SelectOption> selectedValues{get;set;}                       //used for the selectedOption type selectedValues 
    Set<String> picklistValues = new Set<String>();                          //used for the selected picklist values
    Public List<String> leftSelected {get;set;}                              //used for leftSelected value
    Public List<String> rightSelected {get;set;}                             // used for the set of rightselected fields
    Set<String> leftValues = new Set<String>();                              //used for showing the leftValues
    Set<String> rightValues = new Set<String>();                             //used for rightValues to show
    Map<String,Schema.SobjectType> objMap = Schema.getGlobalDescribe();      //Returns a map of all sObject names(key) to sObject Token(values)
    public List<String> displayRecords{get;set;}                             //Used to displayRecords of list of String
    public Boolean componentValue{get;set;}                                  //Used to define the component value either true or false
    public Boolean hideFields{get;set;}                                      //Used to define the hide fields value either true or false
    public List<String> componentFields{get;set;}                            //Used for showing the componentFields of list of string
    public Boolean disableRemove{get;set;}                                   //Used for showing the buttons that the are disable or not
    public Boolean disableAdd{get;set;}
    
    public PaginationController(){                                           //Default Constructor and initialize its variables 
   		 objects  = new List<SelectOption>(); 
         fieldshow = new List<SelectOption>();
         leftSelected =new List<String>();
         rightSelected = new List<String>();
         selectedValues = new List<SelectOption>();
         componentValue = false;
         hideFields = false;
         componentFields = new List<String>();
        /* create a Map with object name as key */
        
        Set<String> keys = objMap.keySet();     
        objects.add(new SelectOption('', '--None--'));
        for(String s : keys){
           Schema.SobjectType obj = objMap.get(s);          //this will return the corresponding objectType
                /* Get the description*/
           Schema.DescribeSobjectResult result = obj.getDescribe();// Returns the describe cObject result for this field.and contains a method for describing Sobjects. 
               //check weather object is a custom
           if(result.isQueryable() && result.isDeletable() && result.isAccessible() && result.isCreateable() && result.isUpdateable()){
               objects.add(new SelectOption(result.getName(), result.getLabel()));//for filtering the objects and show only the objects that can work on standard set controller
               leftValues.addAll(picklistValues);             
            }   
        }
    }
    
       public void showfields(){                                                      //Method for showing fields
         hideFields = true;
         fieldShow.clear();
         Map<String,Schema.SObjectField> fMap = objMap.get(selectedObject).getDescribe().fields.getMap();
         for(Schema.SObjectField s : fmap.values()){
            Schema.DescribeFieldResult resultDescribe = s.getDescribe();  
            fieldShow.add(new SelectOption(resultDescribe.getName(),resultDescribe.getLabel()));
            //System.debug('String'+fieldshow);
        }
            fieldShow.sort(); 
           
    }
        
      public void Deselect(){                                                      //Method for remove left fields 
         leftSelected.clear();
         for(String s : rightSelected){
           rightValues.remove(s);
           leftValues.add(s);
        }
    }
      public void add(){                                                             //Method while click add button it will add left fields to the right side
        //Loop throuh fieldShow
        //Get each selectOption opt
        //check if leftSelected contains opt.getValue() - add it in selectedValues
        //else add it in temp list
        //put this temp list in fieldShow
        //
        //System.debug('leftSelected'+leftSelected);
        
            for(Integer i = 0;i<fieldShow.size();i++){
                if(leftSelected.contains(fieldShow[i].getValue())){                   
                    Selectoption op = new Selectoption(fieldShow[i].getValue(), fieldShow[i].getLabel());
                    selectedValues.add(op);
                    componentFields.add(fieldShow[i].getValue());
                    System.debug('fieldShow[i].getValue()'+fieldShow[i].getLabel());
                    fieldshow.remove(fieldshow.indexOf(op));
                    i--;
                }
            } 
        
                    selectedValues.sort();
    }
    
    
     public void remove(){                                                     //Method for remove field from right side to left side
        for(String st:rightSelected){
            for(Integer i = 0;i<selectedValues.size();i++){
                if(st==selectedValues[i].getValue()){
                    SelectOption opp = new SelectOption(st,selectedValues[i].getLabel());
                    selectedValues.remove(selectedValues.indexOf(opp));
                    componentFields.remove(rightSelected.indexOf(st));
                    fieldshow.add(opp);
                }
            }
        }
                   fieldshow.sort();
    }
    
     public void process(){                                                     //Method for showing the related record of the selected field 
        displayRecords = new List<String>();
         for(selectOption s : selectedValues){
            displayRecords.add(s.getValue());
         }
         //System.debug('Selectedobject'+Selectedobject);
         System.debug('displayRecords'+displayRecords);
         componentValue=true;
    }
    public void reset(){
        
    }   
}