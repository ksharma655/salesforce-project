public class Work {
    public static Integer p{get;set;}
        

    Static{
        System.debug('Static show');
        p=10;
    }
    {
       System.debug('Initializer block');
        p=20;
    }
    public Work(){
        System.debug('Constructor');
        p=30;
    }
    public Integer gett(){
        System.debug('get method');
        return p;
    }
    public void setg(){
        System.debug('set method');
    }

}