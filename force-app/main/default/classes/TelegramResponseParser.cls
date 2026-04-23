public class TelegramResponseParser {

	public Integer update_id {get;set;} 
	public Message message {get;set;} 

	public TelegramResponseParser(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'update_id') {
						update_id = parser.getIntegerValue();
					} else if (text == 'message') {
						message = new Message(parser);
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class Message {
		public Integer message_id {get;set;} 
		public From_Z from_Z {get;set;} // in json: from
		public Chat chat {get;set;} 
		public Integer date_Z {get;set;} // in json: date
		public String incmoingText {get;set;} 
        public List<Photo> photo {get;set;}
        public Document document {get;set;}
        public Video video {get;set;}
        public New_chat_participant new_chat_member {get;set;} 
        public Left_chat_participant left_chat_member {get;set;}

		public Message(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'message_id') {
							message_id = parser.getIntegerValue();
						} else if (text == 'from') {
							from_Z = new From_Z(parser);
						} else if (text == 'chat') {
							chat = new Chat(parser);
						} else if (text == 'date') {
							date_Z = parser.getIntegerValue();
						} else if (text == 'text') {
							incmoingText = parser.getText();
						} else if (text == 'photo') {
							photo = arrayOfPhoto(parser);
						} else if (text == 'document') {
							document = new Document(parser);
						}else if (text == 'video') {
							video = new Video(parser);
						}else if (text == 'new_chat_member') {
							new_chat_member = new New_chat_participant(parser);
						}else if (text == 'left_chat_member') {
							left_chat_member = new Left_chat_participant(parser);
						}else {
							System.debug(LoggingLevel.WARN, 'Message consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class From_Z {
		public Long id {get;set;} 
		public Boolean is_bot {get;set;} 
		public String first_name {get;set;} 
		public String last_name {get;set;} 
		public String username {get;set;} 
		public String language_code {get;set;} 

		public From_Z(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getLongValue();
						} else if (text == 'is_bot') {
							is_bot = parser.getBooleanValue();
						} else if (text == 'first_name') {
							first_name = parser.getText();
						} else if (text == 'last_name') {
							last_name = parser.getText();
						} else if (text == 'username') {
							username = parser.getText();
						} else if (text == 'language_code') {
							language_code = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'From_Z consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
   
	public class Chat {
		public Long id {get;set;} 
		public String first_name {get;set;} 
		public String last_name {get;set;} 
		public String username {get;set;} 
		public String type {get;set;}
        public String title {get;set;}

		public Chat(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getLongValue();
						} else if (text == 'first_name') {
							first_name = parser.getText();
						} else if (text == 'last_name') {
							last_name = parser.getText();
						} else if (text == 'username') {
							username = parser.getText();
						} else if (text == 'type') {
							type = parser.getText();
						} else if (text == 'title') {
							title = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Chat consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
    
    public class Photo {
		public String file_id {get;set;} 
		public String file_unique_id {get;set;} 
		public Integer file_size {get;set;} 
		public Integer width {get;set;} 
		public Integer height {get;set;} 

		public Photo(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'file_id') {
							file_id = parser.getText();
						} else if (text == 'file_unique_id') {
							file_unique_id = parser.getText();
						} else if (text == 'file_size') {
							file_size = parser.getIntegerValue();
						} else if (text == 'width') {
							width = parser.getIntegerValue();
						} else if (text == 'height') {
							height = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Photo consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
    
    private static List<Photo> arrayOfPhoto(System.JSONParser p) {
        List<Photo> res = new List<Photo>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Photo(p));
        }
        return res;
    }
    
    
    public class Document {
		public String file_name {get;set;} 
		public String mime_type {get;set;} 
		public String file_id {get;set;} 
		public String file_unique_id {get;set;} 
		public Integer file_size {get;set;} 

		public Document(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'file_name') {
							file_name = parser.getText();
						} else if (text == 'mime_type') {
							mime_type = parser.getText();
						} else if (text == 'file_id') {
							file_id = parser.getText();
						} else if (text == 'file_unique_id') {
							file_unique_id = parser.getText();
						} else if (text == 'file_size') {
							file_size = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Document consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
    
    
    public class Thumb {
		public String file_id {get;set;} 
		public String file_unique_id {get;set;} 
		public Integer file_size {get;set;} 
		public Integer width {get;set;} 
		public Integer height {get;set;} 

		public Thumb(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'file_id') {
							file_id = parser.getText();
						} else if (text == 'file_unique_id') {
							file_unique_id = parser.getText();
						} else if (text == 'file_size') {
							file_size = parser.getIntegerValue();
						} else if (text == 'width') {
							width = parser.getIntegerValue();
						} else if (text == 'height') {
							height = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Thumb consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Video {
		public Integer duration {get;set;} 
		public Integer width {get;set;} 
		public Integer height {get;set;} 
		public String file_name {get;set;} 
		public String mime_type {get;set;} 
		public Thumb thumb {get;set;} 
		public String file_id {get;set;} 
		public String file_unique_id {get;set;} 
		public Integer file_size {get;set;} 

		public Video(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'duration') {
							duration = parser.getIntegerValue();
						} else if (text == 'width') {
							width = parser.getIntegerValue();
						} else if (text == 'height') {
							height = parser.getIntegerValue();
						} else if (text == 'file_name') {
							file_name = parser.getText();
						} else if (text == 'mime_type') {
							mime_type = parser.getText();
						} else if (text == 'thumb') {
							thumb = new Thumb(parser);
						} else if (text == 'file_id') {
							file_id = parser.getText();
						} else if (text == 'file_unique_id') {
							file_unique_id = parser.getText();
						} else if (text == 'file_size') {
							file_size = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Video consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
    
    
    public class New_chat_participant {
		public Long id {get;set;} 
		public Boolean is_bot {get;set;} 
		public String first_name {get;set;} 
		public String last_name {get;set;} 

		public New_chat_participant(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getLongValue();
						} else if (text == 'is_bot') {
							is_bot = parser.getBooleanValue();
						} else if (text == 'first_name') {
							first_name = parser.getText();
						} else if (text == 'last_name') {
							last_name = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'New_chat_participant consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
    public class Left_chat_participant {
		public Long id {get;set;} 
		public Boolean is_bot {get;set;} 
		public String first_name {get;set;} 
		public String last_name {get;set;} 

		public Left_chat_participant(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getLongValue();
						} else if (text == 'is_bot') {
							is_bot = parser.getBooleanValue();
						} else if (text == 'first_name') {
							first_name = parser.getText();
						} else if (text == 'last_name') {
							last_name = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Left_chat_participant consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
    
	public static TelegramResponseParser parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return new TelegramResponseParser(parser);
	}
	
	public static void consumeObject(System.JSONParser parser) {
		Integer depth = 0;
		do {
			System.JSONToken curr = parser.getCurrentToken();
			if (curr == System.JSONToken.START_OBJECT || 
				curr == System.JSONToken.START_ARRAY) {
				depth++;
			} else if (curr == System.JSONToken.END_OBJECT ||
				curr == System.JSONToken.END_ARRAY) {
				depth--;
			}
		} while (depth > 0 && parser.nextToken() != null);
	}
}