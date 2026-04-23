global class TelegramBatchClass implements Database.Batchable<sObject>,Schedulable {
    
    
    global void execute(SchedulableContext sc){
        Database.executeBatch(this, 1000);
    }
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        string TelegramChatmsg = 'select id,Message__c,Chat__r.Chat_ID__c,Chat__r.Title__c,Chat__r.Chat_Member_Count__c,Status__c,Case__c,Case__r.OwnerId, Case__r.Owner.Type, Case__r.Owner.Email from Telegram_ChatMessage__c where status__c=\'New\'';
        return database.getQueryLocator(TelegramChatmsg);
    }
    
    
    global void execute(Database.BatchableContext bc, List<Telegram_ChatMessage__c> Scope) {
        Set<ID> caseIds = new Set<ID>();
        Set<ID> userIDs = new Set<ID>();
        Set<ID> queueIDs = new Set<ID>();
        Set<ID> ownerIds = new Set<ID>();
        try{
            for(Telegram_ChatMessage__c TCM : Scope){
                if(TCM.Case__c != null){
                    caseIds.add(TCM.case__c);
                    ownerIds.add(TCM.Case__r.OwnerId);
                    
                
                    if(TCM.Case__r.Owner.Type == 'User'){
                        userIDs.add(TCM.Case__r.OwnerId);    
                    }else if(TCM.Case__r.Owner.Type == 'Queue'){
                        queueIDs.add(TCM.Case__r.OwnerId);
                    }
               }
            }
            
            Map<ID,Set<string>> ownerEmailMap = get_Owner_Email_Map(userIDs,queueIDs);
            
            Map<ID,Set<String>> ownerChatMap = get_Owner_Chat_Map(Scope,ownerIds);
            
            //Loop through each unique owner and sent out a email to them for all the Cases open under them with new message
            List<Messaging.Email> emailList = new List<Messaging.Email>();
            for(ID ownerID : ownerIds){
                Set<String> toEmailAddress = ownerEmailMap.get(ownerID);
                Set<String> chatTitles = ownerChatMap.get(ownerID);
                
                if(toEmailAddress != null && chatTitles!= null && toEmailAddress.size() > 0 && chatTitles.size() > 0 ){
                    String emailBody = get_email_Body(chatTitles);
                    List<String> emailAddresslist = new List<String>();
                    emailAddresslist.addAll(toEmailAddress); //Get set of email address and convert into list
                    
                    Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                    email.setToAddresses(emailAddresslist);
                    email.setSubject('Unread messages available in the Telegram Chat');
                    email.setHtmlBody(emailbody);
                    
                    emailList.add(email);    
                }
                
            }
            
            if(emailList.size() > 0){
                Messaging.sendEmail(emailList,false);    
            }
            
            
                
         }catch(Exception ex){
            System.debug('Error is :' + ex.getStackTraceString() + ex.getMessage());
        }
        
   }
    
    global String get_email_Body(Set<String> chatTitles){
        String emailBody = '';
        try{
            emailBody = 'Hi Team <br/><br/>'+
                    'There are Unread messages for the Cases assigned under you. ' +
                    '<br/>Please login to your salesforce account to see these messages.' +
                    '<br/>You have unread messages in below Chat:' ;
            if(chatTitles != null && chatTitles.size() > 0){
                Integer titleSequence = 1;
                for(String title : chatTitles ){
                    emailBody = emailBody + '<br/>' + titleSequence +'. ' + title ;
                    titleSequence++;
                }
            }   
            emailBody = emailBody  + '<br/><br/>Thanks And Regards<br/> Telegram Integration'; 
                    
        }catch(Exception ex){
            System.debug('Error is :' + ex.getStackTraceString() + ex.getMessage());
        }
        
        return emailBody;
    }
    
    global Map<ID,Set<String>> get_Owner_Chat_Map(List<Telegram_ChatMessage__c> chatMesageList, Set<ID> ownerIds){
        Map<ID,Set<String>> ownerChatMap = new Map<ID,Set<String>>();
        try{
            for(ID ownerID : ownerIds ){
                Set<String> chatTitle = new Set<String>();
                for(Telegram_ChatMessage__c chatMsg : chatMesageList){
                    if(ownerID == chatMsg.Case__r.OwnerId){
                        chatTitle.add(chatMsg.Chat__r.Title__c);    
                    }
                }
                ownerChatMap.put(ownerID,chatTitle); //Put all the Chat titles against the owner of Case if its same
            }
        }catch(Exception ex){
            System.debug('Error is :' + ex.getStackTraceString() + ex.getMessage());
        }
        return ownerChatMap;
    }
    
    global Map<ID,Set<String>> get_Owner_Email_Map(Set<ID> userIDs, Set<ID> queueIDs){
        Map<ID,Set<String>> ownerEmailMap = new Map<ID,Set<String>>();
        try{
            List<User> userList = [select id,email from user where id IN :userIDs];
            
            //Fetch email address for the indiviual Users who are owner of Case
            for( user u : userList){
                Set<String> userEmailAddress = new Set<String>();
                userEmailAddress.add(u.Email);
                ownerEmailMap.put(u.id,userEmailAddress);
            }

            //Fetch email address for all the members in the queue
            for(ID queueID : queueIDs ){
                Set<String> memberEmailAddress = get_Queue_Member_Email(queueID);
                ownerEmailMap.put(queueID,memberEmailAddress);
            }
            
        }catch(Exception ex){
            system.debug('Error is : ' + ex.getStackTraceString() + ex.getMessage());
        }
            
        return ownerEmailMap;    
    }
        
    global Set<String> get_Queue_Member_Email(ID queueID){
        Set<string> memberEmails = new Set<String>();
        try{
            //Map<Id,Group> Salesqueues = new Map<Id,Group> ([SELECT Id, name FROM Group WHERE type='Queue' and id in :ownerIDs]);
            //Map<Id,GroupMember> Salesmembers = new Map<Id,GroupMember>(); 
            Set<ID> userIds = new Set<ID>();
            
            List<GroupMember> groupMemberList = [SELECT UserOrGroupId 
                                                  FROM GroupMember 
                                                  WHERE Groupid =: queueID ];
            for(GroupMember gm: groupMemberList ){
                userIds.add(gm.UserOrGroupId); //Collect all the userids from the Groupmember   
            }
            
            for(User u : [select id,email from user where id IN :userIds]){
                memberEmails.add(u.email); //Add email of each group member in the Set   
            }
       }catch(Exception ex){
            system.debug('Error is : ' + ex.getStackTraceString() + ex.getMessage());
       }
        
       return memberEmails;
        
    }
    
    global void finish(Database.BatchableContext bc) {
        system.debug('Batch job Id is...' + bc.getJobId());
    }
    
    global void testBatch(List<Telegram_ChatMessage__c> Scope){
        Set<ID> caseIds = new Set<ID>();
        Set<ID> userIDs = new Set<ID>();
        Set<ID> queueIDs = new Set<ID>();
        Set<ID> ownerIds = new Set<ID>();
        try{
            for(Telegram_ChatMessage__c TCM : Scope){
                if(TCM.Case__c != null){
                    caseIds.add(TCM.case__c);
                    ownerIds.add(TCM.Case__r.OwnerId);
                    
                    if(TCM.Case__r.Owner.Type == 'User'){
                        userIDs.add(TCM.Case__r.OwnerId);    
                    }else if(TCM.Case__r.Owner.Type == 'Queue'){
                        queueIDs.add(TCM.Case__r.OwnerId);
                    }
               }
            }
            
            Map<ID,Set<string>> ownerEmailMap = get_Owner_Email_Map(userIDs,queueIDs);
            
            Map<ID,Set<String>> ownerChatMap = get_Owner_Chat_Map(Scope,ownerIds);
            
            system.debug('Owner id for processing is: ' + ownerIDs);
                
            //Loop through each unique owner and sent out a email to them for all the Cases open under them with new message
            List<Messaging.Email> emailList = new List<Messaging.Email>();
            for(ID ownerID : ownerIds){
                Set<String> toEmailAddress = ownerEmailMap.get(ownerID);
                Set<String> chatTitles = ownerChatMap.get(ownerID);
                if(toEmailAddress != null && chatTitles!= null && toEmailAddress.size() > 0 && chatTitles.size() > 0 ){
                    String emailBody = get_email_Body(chatTitles);
                    List<String> emailAddresslist = new List<String>();
                    emailAddresslist.addAll(toEmailAddress); //Get set of email address and convert into list
                    
                    Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                    email.setToAddresses(emailAddresslist);
                    email.setSubject('Unread messages available in the Telegram Chat');
                    email.setHtmlBody(emailbody);
                    
                    emailList.add(email);  
                    
                    system.debug('Email added for with body : ' + emailAddresslist + 'title are :'+ chatTitles  );
                }
                
            }
            
            if(emailList.size() > 0){
                system.debug('Email list is : ' + emailList );
                List<Messaging.SendEmailResult> sentResult =  Messaging.sendEmail(emailList,false);
                if(sentResult != null){
                    for(Messaging.SendEmailResult result : sentResult){
                        system.debug('Result succes is:  ' + result.isSuccess() + ' errors are :' + result.getErrors() );
                    }
                }
            }
            
            
                
         }catch(Exception ex){
            System.debug('Error is :' + ex.getStackTraceString() + ex.getMessage());
        }
        
   }
    
    
}