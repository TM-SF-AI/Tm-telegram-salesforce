@IsTest
public class TelegramResponseParserTest {

@IsTest    
      public static void TestTelegramResponseParserTest(){
   String response ='{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"text":"Welcome","photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}';
          
//legramResponseParser.parse('{"update_id":189936306,"message":{"message_id":90,"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},"date":1651216841,"text":"Welcome","photo":[{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ","file_unique_id":"AQAD164xG0VTEFR4","file_size":1017,"width":90,"height":71},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ","file_unique_id":"AQAD164xG0VTEFRy","file_size":9314,"width":320,"height":252},{"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ","file_unique_id":"AQAD164xG0VTEFR9","file_size":20466,"width":716,"height":564}],"document":{"file_name":"24 Aug task on time tracker.xlsx","mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet","file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ","file_unique_id":"AgADmwUAAkVTEFQ","file_size":11191},"video":{"duration":1412,"width":1680,"height":1026,"file_name":"video1014663203.mp4","mime_type":"video/mp4","thumb":{"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA","file_unique_id":"AQADnAUAAkVTEFRy","file_size":674,"width":320,"height":195},"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ","file_unique_id":"AgADnAUAAkVTEFQ","file_size":53061823},"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}}}');
  TelegramResponseParser telegramResponse = TelegramResponseParser.parse(response);
    Integer updateId = telegramResponse.update_id;
       System.assertEquals(updateId, 189936306);   
          
          /*
		String json=		'{'+
		'"update_id":189936306,'+
		'"message":{'+
		'"message_id":90,'+
		'"from":{"id":5340871858,"is_bot":false,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","language_code":"en"},'+
		'"chat":{"id":5340871858,"first_name":"Naziya","last_name":"Ahemad","username":"nazi_786","type":"private"},'+
		'"date":1651216841,'+
		'"text":"Welcome",'+
		'"photo":['+
		'{'+
		'"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADcwADJAQ",'+
		'"file_unique_id":"AQAD164xG0VTEFR4",'+
		'"file_size":1017,'+
		'"width":90,'+
		'"height":71'+
		'},'+
		'{'+
		'"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADbQADJAQ",'+
		'"file_unique_id":"AQAD164xG0VTEFRy",'+
		'"file_size":9314,'+
		'"width":320,'+
		'"height":252'+
		'},'+
		'{'+
		'"file_id":"AgACAgUAAxkBAAIBrmKB-V5febzTi4kM2ysQHv3GAdJrAALXrjEbRVMQVJJUthRJg3V3AQADAgADeAADJAQ",'+
		'"file_unique_id":"AQAD164xG0VTEFR9",'+
		'"file_size":20466,'+
		'"width":716,'+
		'"height":564'+
		'}'+
		'],'+
		'"document":{'+
		'"file_name":"24 Aug task on time tracker.xlsx",'+
		'"mime_type":"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",'+
		'"file_id":"BQACAgUAAxkBAAIBr2KB-1_lztE9Y9FnX4od5KJJuht_AAKbBQACRVMQVFsYHYqGiWYRJAQ",'+
		'"file_unique_id":"AgADmwUAAkVTEFQ",'+
		'"file_size":11191'+
		'},'+
		'"video":{'+
		'"duration":1412,'+
		'"width":1680,'+
		'"height":1026,'+
		'"file_name":"video1014663203.mp4",'+
		'"mime_type":"video/mp4",'+
		'"thumb":{'+
		'"file_id":"AAMCBQADGQEAAgGwYoH72j3zzG8w63FlkizOjNc3d4QAApwFAAJFUxBU-2HN_AoUmn4BAAdtAAMkBA",'+
		'"file_unique_id":"AQADnAUAAkVTEFRy",'+
		'"file_size":674,'+
		'"width":320,'+
		'"height":195'+
		'},'+
		'"file_id":"BAACAgUAAxkBAAIBsGKB-9o988xvMOtxZZIszozXN3eEAAKcBQACRVMQVPthzfwKFJp-JAQ",'+
		'"file_unique_id":"AgADnAUAAkVTEFQ",'+
		'"file_size":53061823'+
		'},'+
		'"new_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},'+
		'"new_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},'+
		'"new_chat_members":[{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}],'+
		'"left_chat_participant":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"},'+
		'"left_chat_member":{"id":5384593559,"is_bot":false,"first_name":"Rabeen","last_name":"Mathew"}'+
		'}'+
		'}';
		TelegramResponseParserTest obj = parse(json);
		System.assert(obj != null);
*/
        }
}