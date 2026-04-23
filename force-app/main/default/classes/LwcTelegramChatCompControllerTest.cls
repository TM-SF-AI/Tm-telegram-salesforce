@isTest
public class LwcTelegramChatCompControllerTest {
    
    @isTest    
    public static void telegramChatTestCases(){
        string tchatID;
        string telChatID;
        string telTitle;
        string tchatMsgId;
        string tMessage;
        string tCID;
        string tcaseID;
        string tchatcaseID;
        
        List<Telegram_Chat__c> tChats = new List<Telegram_Chat__c>();
        
        Telegram_Chat__c  telChat = new Telegram_Chat__c ();
        telChat.Bot_User_Name__c = 'PAAY_Support';
        telChat.Chat_ID__c = '-732582029';
        telChat.Chat_Member_Count__c = 1;
        telChat.First_Name__c = 'fname';
        telChat.Last_Name__c = 'lname';
        telChat.Last_Update__c = System.now();
        telChat.Name = 'a0k3J000000gUhj';
        telChat.Title__c='Testing bot techmindz';
        telChat.Type__c='group';
        tChats.add(telChat);
        
        insert tChats;
        System.assert(!tChats.isEmpty(),'List should not be empty');
        for(Telegram_Chat__c tchat: tChats){
            tchatID = tchat.ID;
            telChatID =tchat.Chat_ID__c;
            telTitle=tchat.Title__c;
        }
        
        List<Telegram_ChatMessage__c> tChatMSGs = new List<Telegram_ChatMessage__c>();
        
        Telegram_ChatMessage__c chatMsg = new  Telegram_ChatMessage__c ();
        chatMsg.Chat__c = tchatID;
        chatMsg.First_Name__c = 'fname';
        chatMsg.From_ID__c = '5341045521';
        chatMsg.Last_Name__c = 'lname';
        chatMsg.Message__c = 'test 3423';
        chatMsg.Message_ID__c = '658';
        chatMsg.Sent_Date__c = System.now();
        chatMsg.Status__c = 'Read';
        chatMsg.User_Name__c = 'testname';
        tChatMSGs.add(chatMsg);    
        
        insert tChatMSGs;
        System.assert(!tChatMSGs.isEmpty(),'List should not be empty');
        for(Telegram_ChatMessage__c tChatMSG: tChatMSGs){
            tchatMsgId = tChatMSG.ID;
            tMessage =tChatMSG.Message__c;
            tCID=tChatMSG.Chat__c;
        }       
        
        List<Case> tcases = new List<Case>();
        Case newCase1 = new Case ();
        //newCase1.CreatedDate = System.now();
        newCase1.Subject = 'Case is created by Telegram bot :PAAY_support for Testing bot techmindz';
        //newCase1.RecordTypeId = '0124W000001bMJZQA2';
        newCase1.Origin = 'Telegram-Integration';
        newCase1.Priority = 'Medium';
        newCase1.Status = 'Closed';
        newCase1.Telegram_Chat_ID__c = tchatID;
        tcases.add(newCase1);
        
        insert   tcases;
        System.assert(!tcases.isEmpty(),'List should not be empty');
        for(Case tcase: tcases){
            tcaseID = tcase.ID;
        }              
        
        List<Telegram_Chat_Case__c> tchatcases = new List<Telegram_Chat_Case__c>();     
        Telegram_Chat_Case__c chatTCase = new Telegram_Chat_Case__c ();
        chatTCase.Case__c = tcaseID;
        chatTCase.Chat_ID__c = tchatID;
        tchatcases.add(chatTCase);
        
        insert  tchatcases;  
        System.assert(!tchatcases.isEmpty(),'List should not be empty');
        for(Telegram_Chat_Case__c tchatcase: tchatcases){
            tchatcaseID = tchatcase.ID;
        }   
        
        LwcTelegramChatCompController.getSelectedChatUserData(newCase1.Id);
        LwcTelegramChatCompController.getSearchChatUsers(telTitle);
        LwcTelegramChatCompController.getChatMessages(telChatID);
        LwcTelegramChatCompController.createChatMessage(tCID, tMessage);
        LwcTelegramChatCompController.updateMessageStatus(tCID);
    }
    
}