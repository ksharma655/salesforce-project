public class SchemaExample2 {
    public List<String> fields {get;set;}
    public SchemaExample2(){
        Schema.DescribeSObjectResult result = Account.SobjectType.getDescribe();
        Map<String,Schema.SobjectField> fldMap = result.fields.getMap();
        set<String> keys = fldMap.keySet();
        fields = new List<String>(keys);
    }
}