public without sharing class TelegramCaseManagementUtility {
    
      @TestVisible public static Boolean isFirstTime = true;
    
    public class caseResponse{
        public String updateMessage ='';
        public Boolean newReopen = false;
        public String caseID ='';
    }
    
    public static caseResponse CaseManagement(String ChatID,String message, String Title){
        caseResponse res = new caseResponse();
        try{
            list<Telegram_Chat_Case__c> chatCase= [Select Chat_ID__c,Case__c,Case_Status__c 
                                                   from Telegram_Chat_Case__c 
                                                   where Chat_ID__c =: ChatID order by Createddate desc];
            
            If(chatCase != null && chatCase.Size() > 0){
                res.caseID = chatCase[0].Case__c;
                If(chatCase[0].Case_Status__c == 'Closed'){
                    If(message.containsIgnoreCase('openNewCase')){
                        res.newReopen = true;
                        res.caseID = CreateNewCase(Title,ChatID);    
                        CreateChatCase(ChatId,res.caseID);
                        Case newCase = [select id,casenumber from case where id =: res.caseID];
                        if(newCase != null){
                            //res.updateMessage = 'A New case: ' + newCase.casenumber + ' is Open for this chat' ;
                            //res.updateMessage = 'A support representative will be reviewing your request via case: '+ newCase.casenumber +' and will send you a personal response shortly. Please note that our hours of operation are Monday to Friday normal business hours EST.' ;
                            String customMessage1 = CaseAutomatedMessages__c.getInstance('Open New Start').Custom_Message__c;
                            String customMessage2 = CaseAutomatedMessages__c.getInstance('Open New End').Custom_Message__c;
                            res.updateMessage = customMessage1 +' '+newCase.casenumber + ' ' +customMessage2 ;
                          //  TelegramRestApi.SendMessage(chatID, msg);
                        }
                        
                    }else If(message.containsIgnoreCase('reopenCase')){
                        res.newReopen = true;
                        res.caseID = reopencase(chatCase[0].Case__c);
                        Case existingCase = [select id,casenumber from case where id =: res.caseID];
                        if(existingCase != null){
                            //res.updateMessage = 'Case: ' + existingCase.casenumber + ' is re-opened again for this chat' ;
                            String customMessage1 = CaseAutomatedMessages__c.getInstance('Reopen Start').Custom_Message__c;
                            String customMessage2 = CaseAutomatedMessages__c.getInstance('Reopen End').Custom_Message__c;
                            res.updateMessage = customMessage1 +' '+existingCase.casenumber + ' ' +customMessage2 ;
                            //res.updateMessage = 'Case: ' + existingCase.casenumber + ' is re-opened again for this chat. '+'A support representative will be reviewing your request via case: '+ existingCase.casenumber +' and will send you a personal response shortly. Please note that our hours of operation are Monday to Friday normal business hours EST.' ;
                            
                           // TelegramRestApi.SendMessage(chatID, msg);
                        }
                    }
                }
            }else{
                res.newReopen = true;
                res.caseID = CreateNewCase(Title,ChatID);    
                CreateChatCase(ChatId,res.caseID);
                Case newCase = [select id,casenumber from case where id =: res.caseID];
                if(newCase != null){
                    // res.updateMessage = 'A New case: ' + newCase.casenumber + ' is Open for this chat' ;
                    //res.updateMessage = 'A support representative will be reviewing your request via case: '+ newCase.casenumber + ' and will send you a personal response shortly. Please note that our hours of operation are Monday to Friday normal business hours EST.' ;
                    String customMessage1 = CaseAutomatedMessages__c.getInstance('Open New Start').Custom_Message__c;
                    String customMessage2 = CaseAutomatedMessages__c.getInstance('Open New End').Custom_Message__c;
                   res.updateMessage = customMessage1 +' '+newCase.casenumber + ' ' +customMessage2 ;
                }
            }
            
        }Catch(Exception ex){
            system.debug('Error is ' + ex.getStackTraceString());
            
        }
        return res;
    }
    
    Public static String CreateNewCase(String Title,String ChatID){
        string CaseId = '';
        try{
            Case newCase = new Case();
            Group queue = [select Id,type,Name from Group where type= 'Queue' and name ='Telegram Chat Queue' limit 1];
            //ID queueId = [SELECT Queue.Id FROM queuesobject WHERE queue.name='Telegram Chat Queue'].Queue.Id;
            newCase.OwnerId = queue.Id;
            //Id recordTypeId = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Customer Support').getRecordTypeId();
            //newCase.RecordTypeId = recordTypeId;
            newCase.Status = 'New';          
            newCase.Origin = 'Telegram-Integration';
            newCase.Priority = 'Medium';
            newCase.Subject = 'Case is created by Telegram bot : ' + Title ;
            newCase.Telegram_Chat_ID__c = ChatID;
            insert newCase;
            CaseId = newCase.id;
            system.debug('case id '+ CaseId);
            
        }Catch(Exception ex){
            system.debug('Error is ' + ex.getStackTraceString());
            
        }
        return CaseId;
        
    }
    
    Public static void CreateChatCase(string ChatId,string CaseId){
        
        try{
            Telegram_Chat_Case__c tcc = new Telegram_Chat_Case__c();
            tcc.Chat_ID__c = ChatId;
            tcc.Case__c = CaseId;
            insert tcc;
            
        }Catch(Exception ex){
            system.debug('Error is ' + ex.getStackTraceString());
            
        }
    }
    Public static String reopencase(String existingCaseID){
        string caseid = '';
        try{
            Case existingCase = [select id,status from case where id =:existingCaseID];
            if(existingCase != null){
                existingCase.Status = 'Open';
                update existingCase;
                caseid = existingCase.id;
            }
        }Catch(Exception ex){
            system.debug('Error is ' + ex.getStackTraceString());
        }
        return caseid;
    }
    
}