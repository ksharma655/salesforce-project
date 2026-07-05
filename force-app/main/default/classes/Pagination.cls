public class Pagination {
	
    public Map<String , Schema.SObjectType> objListMap = Schema.getGlobalDescribe();
    public List<String> objList {get;set;}
    public List<SelectOption> objNames {get;set;}
    public String SelectedObj {get;set;}
    public List<String> Selectedfield {get;set;}
    public List<String> SelectedfieldtoRemove {get;set;}
    public List<Selectoption> fldlist {get;set;}
    public List<Selectoption> addedfldlist {get;set;}
    public List<String> fields {get;set;}
    public Boolean disableadd{get;set;}
    public Boolean disableremove{get;set;}
    
    public List<Selectoption> getObjListMethod(){
        //Reset disable here
        objList = new List<String>(objListMap.keySet());
        objNames = new List<SelectOption>();
        
        
        
        objNames.add(new SelectOption('--None--','--None--'));
        for(String obj : objList){
            //System.debug(objListMap.get(obj).getDescribe());
            Schema.DescribeSObjectResult DescribedObj = objListMap.get(obj).getDescribe();
            if(DescribedObj.isFeedEnabled() || DescribedObj.isCustom()){
                objNames.add(new SelectOption(DescribedObj.getName(),DescribedObj.getLabel()));
            }
        }
        objNames.sort();
        return objNames;
    }
    public void fieldlist(){
        fldlist = new List<SelectOption>();
        Schema.SObjectType selobjtoken = ObjListMap.get(SelectedObj);
        Map<String , Schema.SobjectField> f = selobjtoken.getDescribe().fields.getMap();
        for(Schema.SObjectField fieldname : f.values()){
            //System.debug(fieldname.getDescribe());
            fldlist.add(new SelectOption(fieldname.getDescribe().getName() , fieldname.getDescribe().getLabel() ));
        }
        fldlist.sort();
        if(addedfldlist!=null){
            addedfldlist.clear();
        }
        disableremove = true;
    }
    public void add(){
        if(addedfldlist == null){
            addedfldlist = new List<SelectOption>();
        }
        for(String s: Selectedfield){
           for(integer i=0; i<fldlist.size();i++){
                if(s==fldlist.get(i).getValue()){
                    addedfldlist.add(new SelectOption(fldlist.get(i).getValue(),fldlist.get(i).getLabel()));
                    fldlist.remove(i);
                }
            }
        }
    addedfldlist.sort();
    if(fldlist.size()==0){
        disableadd=true;
    }
    disableremove = false;
    }
    public void remove(){
        for(String s : SelectedfieldtoRemove){
            for(integer i = 0;i<addedfldlist.size();i++){
                if(s==addedfldlist.get(i).getValue()){
                    addedfldlist.remove(i);
                    fldlist.add(new selectOption(s,s));
                }
            }
        }
        fldlist.sort();
        if(addedfldlist.size()==0){
            disableremove = true;
        }
        disableadd = false;
    }
    public void reset(){
        SelectedObj = '--None--';
        fldlist.clear();
        addedfldlist.clear();
    }
    public void process(){
        
        fields = new List<String>();
        for(selectOption s : addedfldlist ){
            fields.add(s.getValue() );
        }
    }
    
}