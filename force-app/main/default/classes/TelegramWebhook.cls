@RestResource(urlMapping = '/telegramWebhook')
global without sharing class TelegramWebhook {
    
    
    @HttpPost
    global static String doPost(){
        String response ='';
        try{
            response = RestContext.request.requestBody.toString();
            TelegramResponseParser telegramResponse = TelegramResponseParser.parse(response);
            if(telegramResponse != null && telegramResponse.message != null && telegramResponse.message.chat != null ){
                String title =''; 
                String type	= telegramResponse.message.chat.type;
                String text = telegramResponse.message.incmoingText;
                String chatID = String.valueOf(telegramResponse.message.chat.id);
                
                if(type != null ){
                    if(type.equalsIgnoreCase('private')){
                        title =  telegramResponse.message.chat.first_name + ' ' + telegramResponse.message.chat.last_name;  //Set username as Title in Private chat	 
                    }else if(type.equalsIgnoreCase('group')){
                        title =  telegramResponse.message.chat.title;	     
                    }
                }
                
                If(String.isBlank(text)){
                    if(telegramResponse.message.photo != null){
                        text = 'A Photo attachement is shared in the group chat, Please use telegram mobile app to view attachment.';    
                    }else if(telegramResponse.message.document != null){
                        text = 'A file attachement is shared in the group chat, Please use telegram mobile app to view attachment.' ;   
                    }else if(telegramResponse.message.video != null){
                        text = 'A video attachement is shared in the group chat, Please use telegram mobile app to view attachment.' ;   
                    }else if(telegramResponse.message.new_chat_member != null){
                        text = 'A New member: ' + telegramResponse.message.new_chat_member.first_name + ' ' + telegramResponse.message.new_chat_member.last_name + ' is added in the group.' ;   
                    }else if(telegramResponse.message.left_chat_member != null){
                        text = 'Member: ' + telegramResponse.message.left_chat_member.first_name + ' ' + telegramResponse.message.left_chat_member.last_name + ' is removed from the group.' ;   
                    }
                }
                
                TelegramCaseManagementUtility.caseResponse caseRes= TelegramCaseManagementUtility.CaseManagement(chatID, text, Title);
                
                if(caseRes != null && String.isNotBlank(caseRes.caseID) ){
                    
                    
                    Insert_Chat(telegramResponse,caseRes.caseID,title,text); //Insert Chat and its related message
                    TelegramRestApi.getChatMembersCount(chatID); // Insert group member count in the Telegram_Chat
                    
                    if(caseRes.newReopen){
                        TelegramRestApi.SendMessage(chatID, caseRes.updateMessage);
                    }
                    
                    
                }
                
            }
            
            customLog(response); 
            
        }catch(Exception ex){
            system.debug('Error is : '+ ex.getStackTraceString());
            customLog('Error is : '+ ex.getMessage() + ex.getStackTraceString() );
        }
        return response;
    }
    
    public static void Insert_Chat(TelegramResponseParser telegramResponse,String caseID,String title,String textMessage){
        try{
            if(telegramResponse != null && telegramResponse.message != null && telegramResponse.message.chat !=null && telegramResponse.message.from_Z != null){
                Telegram_Chat__c chat = new Telegram_Chat__c();
                chat.Bot_User_Name__c = 'PAAY_Support';
                chat.Chat_ID__c = String.valueOf(telegramResponse.message.chat.id);
                chat.First_Name__c = telegramResponse.message.from_Z.first_name;
                chat.Last_Name__c = telegramResponse.message.from_Z.last_name;
                chat.Last_Update__c = System.now();
                //Add soql query here to query the case and check case status if case closed then no need to call this method
                Case caseRecStatus = [select id,status from case where id =:caseID limit 1 ];
                if(caseRecStatus != null){
                    if(caseRecStatus.Status != 'Closed'){
                        chat.Last_Message__c = textMessage;
                    }
                }
                String chatType = telegramResponse.message.chat.type;
                chat.Title__c = title;    
                chat.Type__c = chatType;
                SObjectField chatExternalID = Telegram_Chat__c.Chat_ID__c;
                Database.UpsertResult result = Database.upsert(chat, chatExternalID);
                if(result.isSuccess() ){
                    Case caseRec = [select id,status from case where id =:caseID limit 1 ];
                    if(caseRec != null){
                        if(caseRec.Status != 'Closed'){
                            Telegram_ChatMessage__c chatMsg = new Telegram_ChatMessage__c();
                            chatMsg.Case__c = caseID;
                            ID chatSFDCID = chat.Id;
                            chatMsg.Chat__c = chatSFDCID;
                            chatMsg.First_Name__c = telegramResponse.message.from_Z.first_name;
                            chatMsg.From_ID__c = String.valueOf(telegramResponse.message.from_Z.id);
                            chatMsg.Last_Name__c = telegramResponse.message.from_Z.last_name;
                            chatMsg.Message__c = textMessage;
                            chatMsg.Message_ID__c = String.valueOf(telegramResponse.message.message_id);
                            chatMsg.Sent_Date__c = System.now();
                            //chatMsg.Sequence__c  = get_Message_Sequence(chatSFDCID);
                            chatMsg.Status__c = 'New';
                            chatMsg.User_Name__c = telegramResponse.message.from_Z.username;
                            //Insert child chat messge record for every incoming message
                            //SObjectField chatExternalID = Telegram_ChatMessage__c.Chat_ID__c;
                            Database.SaveResult msgInsertResult = Database.insert(chatMsg);
                            raisePlateFormEvents(String.valueOf(telegramResponse.message.message_id));
                        } 
                    }
                    
                    
                }
                
                
            }
        }catch(Exception ex){
            system.debug('Error is : '+ ex.getStackTraceString());
            customLog('Error is : '+ ex.getMessage() + ex.getStackTraceString() );
        }
    }
    
    public static void raisePlateFormEvents(String message){
        List<Telegram_Chat_Notify_Users__e> chatNotificationEvents = new List<Telegram_Chat_Notify_Users__e>();
        chatNotificationEvents.add(new Telegram_Chat_Notify_Users__e(User_Message__c = message));
        // Call method to publish events
        List<Database.SaveResult> results = EventBus.publish(chatNotificationEvents);
        
        // Inspect publishing result for each event
        for (Database.SaveResult sr : results) {
            if (sr.isSuccess()) {
                System.debug('Successfully published event.');
            } else {
                for(Database.Error err : sr.getErrors()) {
                    System.debug('Error returned: ' +
                                 err.getStatusCode() +
                                 ' - ' +
                                 err.getMessage());
                }
            }       
        }
    }
    
    public static Integer get_Message_Sequence(String chatID){
        Integer msgSequence = 1;
        try{
            List<Telegram_ChatMessage__c> chatMsgList = [select id from Telegram_ChatMessage__c 
                                                         where Chat__c = :chatID ];
            if(chatMsgList != null && chatMsgList.size() > 0){
                msgSequence = chatMsgList.size() + 1;
            }
        }catch(Exception ex){
            system.debug('Error is : '+ ex.getStackTraceString());
            customLog('Error is : '+ ex.getStackTraceString() + ex.getMessage());
        } 
        
        return msgSequence;
    }
    
    public static void customLog(String message){
        try{
            //Insert for custom logging
            Debug_log__c log = new Debug_log__c();
            if (Schema.sObjectType.Debug_log__c.fields.message__C.isCreateable()) {
            log.message__C = message;
            }
            insert log;
        }catch(Exception ex){
            system.debug('Error is : '+ ex.getStackTraceString());
            
        }
    }
    
}