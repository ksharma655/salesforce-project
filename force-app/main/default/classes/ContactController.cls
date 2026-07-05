public class ContactController {
	
    public Contact contact{get; set;}
    public ContactController(){
        Id id = ApexPages.currentpage().GetParameters().Get('Id');
        contact = (Id == null)? new Contact():[SELECT ID, FirstName,LastName FROM Contact where Id= :id];
    }
    
    public pagereference save(){
        upsert contact;
        pagereference ref = new ApexPages.StandardController(contact).view();
        return ref;
    }
}