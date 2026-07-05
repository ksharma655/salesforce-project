public class Example3 {
    public Map<String,String> options{set;get;}
    public Example3(){
        options = new Map<String,String>();
        Schema.DescribeFieldResult result=Account.Industry.getDescribe();
        if(result.getType()==Schema.DisplayType.PICKLIST){
            List<Schema.PicklistEntry>MYlIST=Result.getPicklistValues();
            for(Schema.PicklistEntry p: myList){
                options.put(p.getLabel(),p.getValue());
            }
        }
    }
 }