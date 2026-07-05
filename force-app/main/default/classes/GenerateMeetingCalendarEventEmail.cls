Public class GenerateMeetingCalendarEventEmail{

    public static void sendInvite(List<Event> eventList,  Map<Id, List<string>> eventIdAndEmailValuesMap, String action) {
        
        List<Messaging.SingleEmailMessage> masterListMails =  new List<Messaging.SingleEmailMessage>(); 
              
        for (Event ev :eventList) {
            
            string subject = 'test subject';
            string link ;
            link = 'test';
            
            List<String> toAddresses = new List<String>();
            toAddresses = eventIdAndEmailValuesMap.containsKey(ev.Id) ? eventIdAndEmailValuesMap.get(ev.Id) : new List<String>();
            // string longFormName = ev.Meeting_Record__r.Committee_Record__r.Committee_Name_Long_Form__c;
            if (toAddresses != NULL && toAddresses.size() >0){
            
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setToAddresses(toAddresses);               
                
                
                mail.setHtmlBody(link);
    
               // mail.setPlainTextBody(ev.Subject);
                mail.setSubject(subject + ' - ' +ev.StartDatetime.year() + '-' + ev.StartDatetime.month() + '-' + ev.StartDatetime.day());
                Messaging.EmailFileAttachment attach = new Messaging.EmailFileAttachment();
                attach.filename = 'meeting.ics';

                attach.ContentType = 'text/calendar; charset=utf-8; method=REQUEST'; //PUBLISH';
                          
                attach.inline = true;
                attach.body = invite(toAddresses, ev, action);
                mail.setFileAttachments(new Messaging.EmailFileAttachment[] {attach});
                masterListMails.add(mail);                              
            }           
        }
        Messaging.sendEmail(masterListMails);
    } 
    
     public static Blob invite(List<String> emailsList, Event ev, string action){
   
        String txtInvite = '';
        string startdateTime;
        string enddateTIme;
        string createdDateTime;
        string lastmodifiedDatTime;
        string subject = 'Hello Test';
        string name = 'Test K';
        string organiser = 'Kushank';
        string location;
        string recId = ev.Id;
                
        startdateTime = ev.StartDatetime.formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        enddateTIme = ev.EndDateTime.formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        createdDateTime = ev.createdDate.formatGMT('yyyyMMdd\'T\'hhmmss\'Z\'');
        lastmodifiedDatTime = ev.lastmodifiedDate.formatGMT('yyyyMMdd\'T\'hhmmss\'Z\'');
        string dateStamp= system.now().formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        location = ev.Location != NULL ? ev.Location :'';
        
        string link = 'https://google.com';
        //string link = system.label.Meeting_Invite_Body + '<br/><br/>';
       // link += system.label.Meeting_Invite_Body_2+ '<br/><br/>';
       // link += 'WebEx: ' +'<a href=''>' +  + '</a><br/>';
       // link += 'Conference Line: '  + ev.Meeting_Record__r.Conference_line__c+ '<br/>';
       // link += 'Meeting room/location: ' + ev.Meeting_Record__r.Location__c+ '<br/>';
                 
        txtInvite += 'BEGIN:VCALENDAR\n'; 
        txtInvite += 'PRODID:-//ACME/DesktopCalendar//EN\n';        
        txtInvite += 'VERSION:2.0\n';        
        txtInvite += 'METHOD:REQUEST\n';              
        txtInvite += 'BEGIN:VEVENT\n';
        txtInvite += 'DTSTAMP:'+dateStamp+'\n';
        txtInvite += 'DTSTART:'+startdatetime+'\n';
        txtInvite += 'DTEND:'+enddatetime+'\n';  
        txtInvite += 'ORGANIZER;CN='+organiser+':mailto:'+organiser + '\n';
        txtInvite += 'UID:'+recId+'\n';       
        for (String email: emailsList) {        
            
            //txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+email+';X-NUM-GUESTS=0:mailto:'+email+'\n'; 
              txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+email+':mailto:'+email+'\n'; 
        }
        string currentUserEmailAddress = userinfo.getuseremail();
        txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+currentUserEmailAddress +':mailto:'+currentUserEmailAddress +'\n';
         
        txtInvite += 'DESCRIPTION:'+link+'\n'; 
        txtInvite += 'LOCATION:' + location + '\n';       
        txtInvite += 'SEQUENCE:0\n';
        txtInvite += 'STATUS:CONFIRMED'+'\n';
        txtInvite += 'SUMMARY:' + subject + '\n';
        txtInvite += 'END:VEVENT\n';
        txtInvite += 'END:VCALENDAR'; 
        return Blob.valueOf(txtInvite);
    }
     
    public static Blob cancel(List<String> emailsList, Event ev, string action){
         
        String txtInvite = '';
        string startdateTime;
        string enddateTIme;
        string createdDateTime;
        string lastmodifiedDatTime;
        string subject = 'Testing Email';
        string name = 'HelloTest';
        string organiser = 'NewTest';
        string location;
        string recId = ev.Id;
                
        startdateTime = ev.StartDatetime.formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        enddateTIme = ev.EndDateTime.formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        createdDateTime = ev.createdDate.formatGMT('yyyyMMdd\'T\'hhmmss\'Z\'');
        lastmodifiedDatTime = ev.lastmodifiedDate.formatGMT('yyyyMMdd\'T\'hhmmss\'Z\'');
        string dateStamp= system.now().formatGMT('yyyyMMdd\'T\'HHmmss\'Z\'');
        location = ev.Location != NULL ? ev.Location :'';
                 
        txtInvite += 'BEGIN:VCALENDAR\n'; 
        txtInvite += 'PRODID:-//ACME/DesktopCalendar//EN\n';        
        txtInvite += 'VERSION:2.0\n';    
        txtInvite += 'CALSCALE:GREGORIAN\n';                        
        txtInvite += 'METHOD:CANCEL\n';                                      
        txtInvite += 'BEGIN:VEVENT\n';
        txtInvite += 'DTSTAMP:'+dateStamp+'\n';
        txtInvite += 'DTSTART:'+startdatetime+'\n';
        txtInvite += 'DTEND:'+enddatetime+'\n';  
        txtInvite += 'ORGANIZER;CN='+organiser+':mailto:'+organiser + '\n';
        txtInvite += 'UID:'+recId+'\n';       
        for (String email: emailsList) {        
            
           // txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+email+';X-NUM-GUESTS=0:mailto:'+email+'\n'; 
             txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+email+':mailto:'+email+'\n'; 
        }
        
        string currentUserEmailAddress = userinfo.getuseremail();
        txtInvite += 'ATTENDEE;CUTYPE=INDIVIDUAL;ROLE=REQ-PARTICIPANT;PARTSTAT=NEEDS-ACTION;RSVP=TRUE;CN='+currentUserEmailAddress +':mailto:'+currentUserEmailAddress +'\n';
        
        txtInvite += 'DESCRIPTION:'+subject+'\n'; 
        txtInvite += 'LOCATION:' + location + '\n';       
        txtInvite += 'SEQUENCE:1\n';
        txtInvite += 'STATUS:CANCELLED'+'\n';
        txtInvite += 'SUMMARY:' + subject + '\n';
        txtInvite += 'TRANSP:OPAQUE'+'\n';  
        txtInvite += 'END:VEVENT\n';
        txtInvite += 'END:VCALENDAR'; 
        return Blob.valueOf(txtInvite);       
     }
}