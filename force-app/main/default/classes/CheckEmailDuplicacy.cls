public class CheckEmailDuplicacy {
    public static void CheckEmailInsert(List<Contact> rclst){
        List<Contact> cnlst = [SELECT LastName,Id,Email FROM Contact];
        for(Contact rec: rclst){
            for(Contact eRec: cnlst){
                if(rec.Email==eRec.Email){
                    rec.addError('Duplicate Email please use Unique email');
                }
            }
        }
    }
        public static void CheckEmailUpdate(List<Contact> rclst){
        List<Contact> cnlst = [SELECT LastName,Id,Email FROM Contact];
        for(Contact rec: rclst){
            for(Contact eRec: cnlst){
                if(rec.Email==eRec.Email && rec.Id != eRec.Id){
                    rec.addError('Duplicate Email please use Unique email');
                }
            }
        }
    }

}