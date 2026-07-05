public class SchemaObjects {
    public List<SelectOption> objects {set;get;}
    public List<String> objlst {set;get;}
    public Map<String ,Schema.SObjectType> mobjects {set;get;}
    public String selectedobj {set;get;}
    public SchemaObjects(){
        objects = new List<SelectOption>();
        objlst=new List<String>();
        mobjects=Schema.getGlobalDescribe();
        objlst.addAll(mobjects.keyset());
        objlst.sort();
        SelectOption p = new SelectOption('None','-None-');
        objects.add(p);
        for(String s:objlst){
            SelectOption op = new SelectOption(s,s);
            objects.add(op);
        }
    }
    
}