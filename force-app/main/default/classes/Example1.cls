public class Example1 {
    public List<String> objects{get;set;}
    public Example1(){
        objects = new List<String>();
        /* create a Map with object name as key */
        Map<String,Schema.SobjectType> objMap = Schema.getGlobalDescribe();
        set<String> keys = objMap.keySet();
        for(String s:keys){
            Schema.SobjectType obj=objMap.get(s);//this will return the corresponding objectType
            /* Get the description*/
            Schema.DescribeSobjectResult result=obj.getDescribe();
            /* check weather object is a custom*/
            if(result.isCustom()){
                objects.add(s);
            }
        }
    
    }
}