/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 06-13-2022
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public class LwcTelegramChatCompController {
    
    @AuraEnabled(cacheable=true)
    public static List<ChatUsersGroupWrapper> getSearchChatUsers(String titleNameParamInApex){
        return getSearchChatUsersImprative(titleNameParamInApex, '');
    }

    @AuraEnabled(cacheable=true)
    public static List<ChatUsersGroupWrapper> getSelectedChatUserData(String caseId){

        List<Case> cases = [SELECT Id, Telegram_Chat_ID__c FROM Case WHERE Id = :caseId];

        if(String.isNotBlank(cases[0].Telegram_Chat_ID__c)){
            return getSearchChatUsersImprative('', cases[0].Telegram_Chat_ID__c);
        }else{
            return null;
        }
        
    }

    @AuraEnabled
    public static List<ChatUsersGroupWrapper> getSearchChatUsersImprative(String titleNameParamInApex, String chatId)
    {
        String titleNameKey = '%'+titleNameParamInApex+'%';
        List<ChatUsersGroupWrapper> searchChatUsersWrapList = new List<ChatUsersGroupWrapper>();
        List<ChatUsersGroupWrapper> ChatUsersGroups = new List<ChatUsersGroupWrapper>();

        String query = 'SELECT  Last_Message__c, New_Message_Count__c, ' + 
                        ' First_Name__c, Last_Name__c, Last_Update__c,  Id,' +
                        ' Bot_User_Name__c, Chat_ID__c, Title__c, Type__c,' +
                        ' Chat_Member_Count__c ' +
                        ' FROM Telegram_Chat__c WHERE ';

        if(String.isNotBlank(chatId)){

            query += ' Chat_ID__c = :chatId';
        }else{

            query += ' Title__c LIKE : titleNameKey';
        }

        query += ' Order By Last_Update__c  DESC';

        for(Telegram_Chat__c chat : Database.query(query))
        {
            ChatUsersGroupWrapper wrap = new ChatUsersGroupWrapper();
            wrap.latestMessage = chat.Last_Message__c;
            wrap.chatId = chat.Chat_ID__c;
            wrap.firstName = chat.First_Name__c;
            wrap.lastName = chat.Last_Name__c;
            wrap.lastUpdateDate = chat.Last_Update__c;
            wrap.boatUserName = chat.Bot_User_Name__c;
            wrap.title = chat.Title__c;
            wrap.type = chat.Type__c;
            wrap.isGroup = chat.Type__c == 'Private' ? false : true;
            wrap.GroupMemberCount = chat.Chat_Member_Count__c;
            if(chat.First_Name__c != null){
                wrap.shortName = chat.First_Name__c.SubString(0,1); 
            }

            if(chat.Last_Name__c != null){
                wrap.shortName += chat.Last_Name__c.SubString(0,1);
            }

            //last message sent timeline start 
            wrap.todayDate = system.today();
            wrap.lastUpdateDateOnly = date.newinstance(chat.Last_Update__c.year(), chat.Last_Update__c.month(), chat.Last_Update__c.day());

            if(chat.Last_Update__c != null && (wrap.lastUpdateDateOnly == wrap.todayDate) ) {
                wrap.recentMsgTime = chat.Last_Update__c.format('h:mm a');
            }

            if(chat.Last_Update__c != null  && (wrap.lastUpdateDateOnly < wrap.todayDate) ) { 
            wrap.recentMsgTime = chat.Last_Update__c.format('MM-dd-YY');
            }
           
            //group initals code start - 26/05/2022
            if(chat.Title__c != null && chat.Type__c == 'group' ){
                wrap.shortName =chat.Title__c.substring(0,1);
                wrap.shortName+=  (chat.Title__c.substring( chat.Title__c.lastIndexOf(' ') + 1)).left(1);
            }
            //group initals code end

            
            wrap.newMsgCount = chat.New_Message_Count__c;
            wrap.showMsgCount = chat.New_Message_Count__c > 0 ? true : false;    
        
            wrap.formattingClassName =  getDynamicClass();
            ChatUsersGroups.add(wrap);
        }
        return ChatUsersGroups;
    }
    
    @AuraEnabled
    public static List<MessageDateWrapper> getChatMessagesImprative(String chatId, Boolean isUpdateMessages)
    {
        if(isUpdateMessages){
            //While getting messages making existing messages to read
            TelegramRestApi.markRead(chatId);
        }
        
        
        Telegram_Settings__mdt metadataRecord = Telegram_Settings__mdt.getInstance('Chat_Messages_Load_Size');
        Map<DateTime, List<Telegram_ChatMessage__c>> mapChatMessageByDate = new Map<DateTime, List<Telegram_ChatMessage__c>>();
        List<MessageDateWrapper> listMessageDateWrapper = new List<MessageDateWrapper>();
        String query = 'SELECT Id, Message__c, Status__c, CreatedDate, Sent_Date__c,Chat__r.Title__c,Chat__r.Type__c, User_Name__c, First_Name__c, Last_Name__c ' +
                        ' FROM Telegram_ChatMessage__c'  +
                        ' WHERE Chat__r.Chat_ID__c =: chatId ';
        
        if(metadataRecord != null){
            query += (' Order By Sequence__c DESC LIMIT ' + metadataRecord.Data__c);
            //query += (' Order By CreatedDate DESC LIMIT ' + metadataRecord.Data__c);
            
        }else{
            query += ' Order By Sequence__c DESC LIMIT 2000';
            //query += ' Order By CreatedDate DESC LIMIT 2000';
        }
        
        System.debug('XXXX' + chatId);
        System.debug('XXXX' + query);
        List<Telegram_ChatMessage__c> chatMessages = Database.query(query);
        System.debug('XXXX'+chatMessages);
        List<Telegram_ChatMessage__c> chatMessagesToProcess = new List<Telegram_ChatMessage__c>();
        for(Integer index = chatMessages.size()-1; index >= 0; index --){
            chatMessagesToProcess.add(chatMessages[index]);
        }

        for(Telegram_ChatMessage__c chatMessage : chatMessagesToProcess){
            system.debug('## message : ' + chatMessage.Message__c);
            DateTime dT = chatMessage.CreatedDate;
            Date myDate = date.newinstance(dT.year(), dT.month(), dT.day());

            if(!mapChatMessageByDate.containsKey(myDate)){
                mapChatMessageByDate.put(myDate, new List<Telegram_ChatMessage__c>());    
            }
            mapChatMessageByDate.get(myDate).add(chatMessage);
        }  
  
        // modified code 24/05/2022
        if(mapChatMessageByDate.size() > 0){
            system.debug('## mapChatMessageByDate key set : ' + mapChatMessageByDate.keySet());
            for(DateTime dt : mapChatMessageByDate.keySet()){
                
                List<ChatMessageWrapper> listChatMessageWrapper = new List<ChatMessageWrapper>();
                for(Telegram_ChatMessage__c chatMsg : mapChatMessageByDate.get(dt)){
                    
                    if(chatMsg.Message__c != null){
                        ChatMessageWrapper wrap = new ChatMessageWrapper();
                        wrap.message = chatMsg.Message__c;
                        wrap.recordId = chatMsg.Id;
                        wrap.status = chatMsg.Status__c;
						wrap.firstName = chatMsg.First_Name__c;
                        wrap.lastName = chatMsg.Last_Name__c;
                        wrap.userName = getUserName(chatMsg);
                        wrap.messageTime = chatMsg.Sent_Date__c.format('h:mm a');
                        if(chatMsg.Status__c == 'New' || chatMsg.Status__c == 'Read'){
                            wrap.isNew = true;
                        }else{
                            wrap.isNew = false;
                        }
						if(chatMsg.First_Name__c != null){
                            wrap.shortName = chatMsg.First_Name__c.SubString(0,1); 
                        }

                        if(chatMsg.Last_Name__c != null){
                            wrap.shortName += chatMsg.Last_Name__c.SubString(0,1);
                        }
                        wrap.formattingClassName =  getDynamicClass();
                        listChatMessageWrapper.add(wrap);
                    }
                }   

                MessageDateWrapper msgWrap = new MessageDateWrapper();
                msgWrap.messageDate = dt;
                msgWrap.chatMessages = listChatMessageWrapper;
                
                listMessageDateWrapper.add(msgWrap);
            }    
        }
        
        system.debug('## listMessageDateWrapper:'+listMessageDateWrapper);
        return listMessageDateWrapper;
    }

	@TestVisible
    static String getUserName(Telegram_ChatMessage__c chatMessageObj){
        String fullName = '';
        fullName += String.isNotBlank(chatMessageObj.First_Name__c) ? chatMessageObj.First_Name__c + ' ' : '';
        fullName += String.isNotBlank(chatMessageObj.Last_Name__c) ? chatMessageObj.Last_Name__c : ''; 
        return fullName;
    }

    @AuraEnabled(cacheable=true)
    public static List<MessageDateWrapper> getChatMessages(String chatId){
        return getChatMessagesImprative(chatId, false);
    }

    @AuraEnabled
    public static Boolean createChatMessage(String chatId, String newMessage){
        try {
            TelegramRestApi.SendMessage(chatId, newMessage);  
            return true;
        } catch (Exception ex) {
            system.debug('## Exception:'+ ex.getMessage() + ' | ' + ex.getLineNumber());
            return false;
        }
    }

    @AuraEnabled
    public static Boolean updateMessageStatus(String chatId){
        try {
            system.debug('chatId===' + chatId);
            TelegramRestApi.markRead(chatId);
            return true;
        } catch (Exception e) {
            system.debug('## exception : ' + e.getMessage());
            throw new AuraHandledException(e.getMessage());
        }
    }

    //Wrapper Class
    public class ChatUsersGroupWrapper{
        @AuraEnabled
        public String chatId{get;set;}
        @AuraEnabled
        public String firstName{get;set;}
        @AuraEnabled
        public String lastName{get;set;}
        @AuraEnabled
        public DateTime lastUpdateDate{get;set;}
        @AuraEnabled
        public String boatUserName{get;set;}
        @AuraEnabled
        public String title{get;set;}
        @AuraEnabled
        public String type{get;set;}
        @AuraEnabled
        public String shortName {get; set;}
        @AuraEnabled
        public String randomColor {get; set;}
        @AuraEnabled
        public String formattingClassName {get; set;}
        @AuraEnabled
        public String latestMessage {get; set;}
        @AuraEnabled
        public Decimal newMsgCount {get; set;}
        @AuraEnabled
        public Boolean showMsgCount {get; set;}
        @AuraEnabled 
        public String recentMsgTime {get; set;}
        @AuraEnabled 
        public Date todayDate {get; set;}
        @AuraEnabled 
        public Date lastUpdateDateOnly {get; set;}
        @AuraEnabled
        public Boolean isGroup {get; set;}
        @AuraEnabled 
        public String shortGName {get; set;}
        @AuraEnabled 
        public Decimal GroupMemberCount {get; set;}
    }

    public class MessageDateWrapper {
        @AuraEnabled
        public DateTime messageDate {get; set;}
        @AuraEnabled
        public List<ChatMessageWrapper> chatMessages {get; set;}
    }

    public class ChatMessageWrapper {
        @AuraEnabled
        public String message {get; set;}
        @AuraEnabled 
        public String status {get; set;}
        @AuraEnabled 
        public Boolean isNew {get; set;}
        @AuraEnabled
        public String messageTime {get; set;}
        @AuraEnabled
        public String recordId {get; set;}
        @AuraEnabled
        public String firstName {get; set;}  
        @AuraEnabled
        public String lastName {get; set;}  
        @AuraEnabled
        public String shortName {get; set;}            
        @AuraEnabled
        public String userName {get; set;}
        @AuraEnabled
        public String formattingClassName {get; set;}
    }


    static String getDynamicClass() {
        Integer x = Integer.valueof((Math.random() * 10));
        String randomColor = '';
        
        if(x == 1){
            randomColor = 'color_one';
        }else if(x == 2){
            randomColor = 'color_two';
        }else if(x == 3){
            randomColor = 'color_three';
        }else if(x == 4){
            randomColor = 'color_four';
        }else if(x == 5){
            randomColor = 'color_five';
        }else if(x == 6){
            randomColor = 'color_six';
        }else if(x == 7){
            randomColor = 'color_saven';
        }else if(x == 8){
            randomColor = 'color_eight';
        }else if(x == 9){
            randomColor = 'color_nine';
        }else if(x == 10){
            randomColor = 'color_ten';
        }
        return 'slds-avatar__initials slds-avatar__initials_inverse text_color '+randomColor;
    }
}