/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 06-13-2022
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public without sharing class TelegramRestApi {

     public static String SendMessage(String chatID,String msg){
        String response= '';
         try{
             msg = msg + ' (From: ' + userinfo.getname() + ' )';
             Insert_Outgoing_Message(chatID,msg);
             
             SendMessageAPI(chatID,msg);
         }Catch(Exception ex){
            System.debug('Error is:' + ex.getStackTraceString() + ex.getMessage());
        }
         
        return response;
     }
    
    @future(callout = true)
    public static void SendMessageAPI(String chatID,String msg){
        String response= '';
         try{
             //string token = System.label.TelegramBotTokenLabel;
             //Replacing custom label with custom settings
             //Id currentUserProfileId = UserInfo.getProfileId();
             //Profile currentUserProfile = [SELECT Id, Name FROM Profile WHERE Id =: currentUserProfileId];
             //TelegramBotTokenSettings__c tbt = TelegramBotTokenSettings__c.getInstance(currentUserProfileId);
             //string token = tbt.TelegramBotToken__c;
            
             string token = TelegramBotTokenSetting__c.getInstance('BotToken').TelegramBotToken__c;
             
             HttpRequest request = new HttpRequest();
             request.setEndpoint('https://api.telegram.org/bot'+token+'/sendMessage?chat_id='+ chatID +'&parse_mode=Markdown&text='+ msg);
             request.setMethod('POST');
             request.setHeader('Content-Type', 'application/json');
             request.setBody('{"chat_id":"' + chatID + '","parse_mode":"Markdown","text":"' + msg  +'"}');
             http httpObj = new http();
             HttpResponse apiResponse = httpObj.send(request);
             response = apiResponse.toString();
          //   TelegramWebhook.customLog(response);
         }Catch(Exception ex){
            System.debug('Error is:' + ex.getStackTraceString() + ex.getMessage());
        }
         
        
     }
    
    //Override Send Message 
    @future(callout = true)
    public static void SendMessageAPI(String chatID,String msg, String replyToID){
        String response= '';
         try{
            //string token = System.label.TelegramBotTokenLabel;
            //Replacing custom label with custom settings
            //Id currentUserProfileId = UserInfo.getProfileId();
            //Profile currentUserProfile = [SELECT Id, Name FROM Profile WHERE Id =: currentUserProfileId];
            //TelegramBotTokenSettings__c tbt = TelegramBotTokenSettings__c.getInstance(currentUserProfileId);
			//string token = tbt.TelegramBotToken__c;
             string token = TelegramBotTokenSetting__c.getInstance('BotToken').TelegramBotToken__c;
             
             HttpRequest request = new HttpRequest();
             request.setEndpoint('https://api.telegram.org/bot'+token+'/sendMessage?chat_id='+ chatID +'&parse_mode=Markdown&text='+ msg + '&reply_to_message_id='+ replyToID);
             request.setMethod('POST');
             request.setHeader('Content-Type', 'application/json');
             request.setBody('{"chat_id":"' + chatID + '","parse_mode":"Markdown","text":"' + msg  +'"}');
             http httpObj = new http();
             HttpResponse apiResponse = httpObj.send(request);
             response = apiResponse.toString();
         }Catch(Exception ex){
            System.debug('Error is:' + ex.getStackTraceString());
        }
         
        
     }

	//Insert outgoing message into chatmessage object model
    public static void Insert_Outgoing_Message(String chatID, String msg){
        try{
            String caseID = '';
            String chatSFDCID = '';
            Telegram_Chat_Case__c chatCase= [Select Chat_ID__c,Case__c
                                             from Telegram_Chat_Case__c 
                                             where Chat_ID__c =: ChatID 
                                             order by Createddate desc limit 1];
            
            Telegram_chat__c chat = [select id from Telegram_chat__c where chat_ID__c =:chatID limit 1 ];
        
            If(chatCase != null && chat != null){
                Telegram_ChatMessage__c chatMsg = new Telegram_ChatMessage__c();
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Case__c.isCreateable()) {
                    chatMsg.Case__c = chatCase.Case__c;
                }
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Chat__c.isCreateable()) {
                    chatMsg.Chat__c = chat.id;
                }
             if (Schema.sObjectType.Telegram_ChatMessage__c.fields.First_Name__c.isCreateable()) {
                chatMsg.First_Name__c = 'PAAY Support';
             }
                 if (Schema.sObjectType.Telegram_ChatMessage__c.fields.From_ID__c.isCreateable()) {
                chatMsg.From_ID__c = 'PAAY_Support Bot';
                 }
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Last_Name__c.isCreateable()) {
                chatMsg.Last_Name__c = 'Bot';
                }
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Message__c.isCreateable()) {
                chatMsg.Message__c = msg;
                }
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Message_ID__c.isCreateable()) {
                chatMsg.Message_ID__c = '';
                }
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Sent_Date__c.isCreateable()) {
                chatMsg.Sent_Date__c = System.now();
                }
                //chatMsg.Sequence__c  = TelegramWebhook.get_Message_Sequence(chat.id);
                if (Schema.sObjectType.Telegram_ChatMessage__c.fields.Status__c.isCreateable()) {
                chatMsg.Status__c = 'Sent';
                }
                 if (Schema.sObjectType.Telegram_ChatMessage__c.fields.User_Name__c.isCreateable()) {
                chatMsg.User_Name__c = '@PAAY_Support';
                 }
                Database.SaveResult msgInsertResult = Database.insert(chatMsg);
                if (Schema.sObjectType.Telegram_chat__c.fields.Last_Update__c.isUpdateable()) {
                chat.Last_Update__c = System.now();
                }
                   if (Schema.sObjectType.Telegram_chat__c.fields.Last_Update__c.isUpdateable()) {
                chat.Last_Message__c = msg; // Added by shiv
                   }
                update chat;
            }
            
            
        }Catch(Exception ex){
            System.debug('Error is:' + ex.getStackTraceString());
        }
    }
    
    public static void markRead(String ChatId){
        list<Telegram_ChatMessage__c> updateList = new list<Telegram_ChatMessage__c>(); 
        if(ChatId != null && ChatId != ''){
            system.debug('chatID' +ChatId);
            list<Telegram_ChatMessage__c> lstmessage =[select id,From_ID__c,Status__c,Chat__c,Chat__r.Chat_ID__c from Telegram_ChatMessage__c 
                                                  where Chat__r.Chat_ID__c =: ChatId and Status__c='New'];
            System.debug('lstmessage====' + lstmessage);
            if(!lstmessage.isEmpty()){
                
                for(Telegram_ChatMessage__c tcm : lstmessage) {
                    
                    tcm.Status__c = 'Read';
                    updateList.Add(tcm);
                }
            }

            if(!updateList.isEmpty()){
                update updateList;
            }

            // lstmessage =[select id,From_ID__c,Status__c,Chat__c,Chat__r.Chat_ID__c from Telegram_ChatMessage__c 
            //                                       where Chat__r.Chat_ID__c =: ChatId and Status__c='New'];
            System.debug('updateList===' + updateList);
            System.debug('updateList===' + lstmessage);
          
        }
        
    } 
   
    @future(callout = true)
    public static void getChatMembersCount(String chatID){
         String response;
         try{
             //string token = System.label.TelegramBotTokenLabel;
             //Replacing custom label with custom settings
             //Id currentUserProfileId = UserInfo.getProfileId();
             //Profile currentUserProfile = [SELECT Id, Name FROM Profile WHERE Id =: currentUserProfileId];
             //TelegramBotTokenSettings__c tbt = TelegramBotTokenSettings__c.getInstance(currentUserProfileId);
             //string token = tbt.TelegramBotToken__c;
             string token = TelegramBotTokenSetting__c.getInstance('BotToken').TelegramBotToken__c;
             
             system.debug('token '+ token);
             HttpRequest request = new HttpRequest();
             request.setEndpoint('https://api.telegram.org/bot'+token+'/getChatMembersCount?chat_id='+ chatID );
             request.setMethod('POST');
             request.setHeader('Content-Type', 'application/json');
             system.debug('sfsg');
             http httpObj = new http();
             HttpResponse apiResponse = httpObj.send(request);
             response = apiResponse.getBody();
             if(String.isNotBlank(response)){
                 Map<String,Object> chatMemberResponse = (Map<String,Object>) JSON.deserializeUntyped(response);
                 if(chatMemberResponse != null){
                    Integer count = (Integer)chatMemberResponse.get('result');
					Telegram_Chat__c telchat = [select id,name,Chat_ID__c,Chat_Member_Count__c from Telegram_Chat__c where Chat_ID__c=:chatID ];
           			telchat.Chat_Member_Count__c= count;
                     Update telchat;
             		// TelegramWebhook.customLog(response);
                 }
                                 
             }
             system.debug('response '+ response);
             
         }Catch(Exception ex){
            System.debug('Error is:' + ex.getStackTraceString() + ex.getMessage());
        }
        
     } 
}