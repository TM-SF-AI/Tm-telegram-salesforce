@istest
public class TelegramWebhook_RestTest {
    
    @istest
    public static void testPostMethod(){
        
        Test.startTest();
        
        
        String response= '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"text":"Welcome","photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        /*RestContext.request = new RestRequest();
        RestContext.response = new RestResponse();
        RestContext.request.requestURI = '/services/apexrest/telegramWebhook';
        RestContext.request.httpMethod = 'Post';*/
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();

        req.requestURI = '/services/apexrest/telegramWebhook';  
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueof(response);
        
        RestContext.request = req;
        RestContext.response= res;
        TelegramWebhook.doPost();
    
        String response2 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response2);
        TelegramWebhook.doPost();
        
        String response3 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"Text":"opennewcase",photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response3);
        TelegramWebhook.doPost();

        String response4 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"Text":"reopencase",photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response4);
        TelegramWebhook.doPost();
        
        String response5 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response5);
        TelegramWebhook.doPost();
        
        String response6 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response6);
        TelegramWebhook.doPost();
        
        String response7 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"group"},"date":1651216841,"Text":"Welcome"},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response7);
        TelegramWebhook.doPost();
        
        String response8 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"group"},"date":1651216841},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response8);
        TelegramWebhook.doPost();
        
        String response9 = '{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"group"},"date":1651216841},"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
        RestContext.request.requestBody = Blob.valueof(response9);
        TelegramWebhook.doPost();
        
        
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
        
        string message = '{"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"}}';
        Debug_log__c log = new Debug_log__c();
        log.message__C = message;
        insert log;
         System.assertNotEquals(null, log.Id);
        
        TelegramWebhook.get_Message_Sequence(chatMsg.Chat__c);
        TelegramWebhook.raisePlateFormEvents(message);
        TelegramWebhook.get_Message_Sequence(telChat.Chat_ID__c);
        TelegramWebhook.customLog(log.message__C);  
        
       Test.stopTest();
        
        
    }

}