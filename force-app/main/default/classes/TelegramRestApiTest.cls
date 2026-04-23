@IsTest
public class TelegramRestApiTest {

  @IsTest
    public static void telegramChatTestCases(){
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
        insert telChat;
         System.assertNotEquals(null, telChat.Id);
        
        
        Telegram_ChatMessage__c chatMsg = new  Telegram_ChatMessage__c ();
        chatMsg.Chat__c = telChat.Id;
        chatMsg.First_Name__c = 'fname';
        chatMsg.From_ID__c = '5341045521';
        chatMsg.Last_Name__c = 'lname';
        chatMsg.Message__c = 'test 3423';
        chatMsg.Message_ID__c = '658';
        chatMsg.Sent_Date__c = System.now();
        chatMsg.Status__c = 'Read';
        chatMsg.User_Name__c = 'testname';
        insert chatMsg;
           System.assertNotEquals(null, chatMsg.Id);
        
        Case newCase1 = new Case ();
         //newCase1.CreatedDate = System.now();
         newCase1.Subject = 'Case is created by Telegram bot :PAAY_support for Testing bot techmindz';
         //newCase1.RecordTypeId = '0124W000001bMJZQA2';
         newCase1.Origin = 'Telegram-Integration';
         newCase1.Priority = 'Medium';
         newCase1.Status = 'New';
         insert   newCase1;  
        System.assertNotEquals(null, newCase1.Id);
        
       Telegram_Chat_Case__c chatTCase = new Telegram_Chat_Case__c ();
       chatTCase.Case__c = newCase1.Id;
       chatTCase.Chat_ID__c = telChat.Chat_ID__c;
       insert  chatTCase;  
       System.assertNotEquals(null, chatTCase.Id);
        
        
        TelegramRestApi.SendMessage(telChat.Chat_ID__c,chatMsg.Message__c);
        Test.setMock(HttpCalloutMock.class, new MockHttpResponseGenerator()); 
        TelegramRestApi.SendMessageAPI(telChat.Chat_ID__c,chatMsg.Message__c, chatMsg.From_ID__c);
        TelegramRestApi.markRead(telChat.Chat_ID__c);
        TelegramRestApi.getChatMembersCount(telChat.Chat_ID__c);
        }    

}