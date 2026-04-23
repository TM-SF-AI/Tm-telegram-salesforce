@IsTest
public class TelegramBatchClassTest {
    
    @testSetup  
    public static void telegramChatTestCases(){
        
        Id systemAdminProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator' LIMIT 1].Id;
        User userExample = new User();
        userExample.Username = 'email1test@test.com';
        userExample.FirstName = 'First';
        userExample.LastName = 'Last';
        userExample.Alias = 'Alias';
        userExample.Email = 'emailtest@test.com';
        userExample.TimeZoneSidKey = 'America/New_York';
        userExample.LocaleSidKey = 'en_US';
        userExample.EmailEncodingKey = 'ISO-8859-1';
        userExample.ProfileId = systemAdminProfileId;
        userExample.LanguageLocaleKey = 'en_US';
        insert userExample;
        
        Group qGroup=new Group(Name='Test Group',Type='Queue');
        insert qGroup;
        QueuesObject q= new QueuesObject (SobjectType='Case',QueueId=qGroup.id);
        insert q;
        
      GroupMember newGMember = new GroupMember(Groupid=qGroup.id,UserOrGroupId=userExample.id);
       insert newGMember;
        
        System.runas(userExample){
        Case newCase1 = new Case ();
        //newCase1.CreatedDate = System.now();
        newCase1.Subject = 'Case is created by Telegram bot :PAAY_support for Testing bot techmindz';
        //newCase1.RecordTypeId = '0124W000001bMJZQA2';
        newCase1.Origin = 'Telegram-Integration';
        newCase1.Priority = 'Medium';
        newCase1.Status = 'New';
        newCase1.OwnerId = userExample.ID;
        insert   newCase1;
        
        Case newCase2 = new Case ();
        //newCase2.CreatedDate = System.now();
        newCase2.Subject = 'Case is created by Telegram bot :PAAY_support for Testing bot techmindz';
        //newCase2.RecordTypeId = '0124W000001bMJZQA2';
        newCase1.Origin = 'Telegram-Integration';
        newCase2.Priority = 'Medium';
        newCase2.Status = 'New';
        newCase2.OwnerId = qGroup.ID;
        insert   newCase2; 
        
        Telegram_Chat__c  telChat = new Telegram_Chat__c ();
        telChat.Bot_User_Name__c = 'PAAY_Support';
        telChat.Chat_ID__c = '-732582029';
        telChat.Chat_Member_Count__c = 1;
        telChat.First_Name__c = 'fname';
        telChat.Last_Name__c = 'lname';
        telChat.Chat_Member_Count__c = 1;
        telChat.Last_Update__c = System.now();
        telChat.Name = 'a0k3J000000gUhj';
        telChat.Title__c='Testing bot techmindz';
        telChat.Type__c='group';
        insert telChat;
        
        
        Telegram_ChatMessage__c chatMsg = new  Telegram_ChatMessage__c ();
        chatMsg.Chat__c = telChat.Id;
        chatMsg.Case__c = newCase1.Id;
        chatMsg.First_Name__c = 'fname';
        chatMsg.From_ID__c = '5341045521';
        chatMsg.Last_Name__c = 'lname';
        chatMsg.Message__c = 'test 3423';
        chatMsg.Message_ID__c = '658';
        chatMsg.Sent_Date__c = System.now();
        chatMsg.Status__c = 'New';
        chatMsg.User_Name__c = 'testname';
        insert chatMsg;
        
        Telegram_ChatMessage__c chatMsg1 = new  Telegram_ChatMessage__c ();
        chatMsg1.Chat__c = telChat.Id;
        chatMsg1.Case__c = newCase2.Id;
        chatMsg1.First_Name__c = 'fname';
        chatMsg1.From_ID__c = '5341045522';
        chatMsg1.Last_Name__c = 'lname';
        chatMsg1.Message__c = 'test 3423';
        chatMsg1.Message_ID__c = '668';
        chatMsg1.Sent_Date__c = System.now();
        chatMsg1.Status__c = 'New';
        chatMsg1.User_Name__c = 'testname';
        insert chatMsg1;
     }
    }
    
    @isTest static void test() {
        Test.startTest();
        TelegramBatchClass uca = new TelegramBatchClass();
        Id batchId = Database.executeBatch(uca);
        List<Telegram_ChatMessage__c> scope = new List<Telegram_ChatMessage__c>();
        scope= [select id,Message__c,Chat__r.Chat_ID__c,Chat__r.Title__c,Chat__r.Chat_Member_Count__c,Status__c,Case__c,Case__r.OwnerId, Case__r.Owner.Type, Case__r.Owner.Email 
                from Telegram_ChatMessage__c where status__c='New'];
     
        
       uca.testBatch(scope);
        Test.stopTest();
        
      //  System.assertEquals(true, Limits.getEmailInvocations()>0, 'Emails should be sent');
    }
    
    
    
}