class ChatRequestModel{


 final String message;

 final String sessionId;



 ChatRequestModel({

 required this.message,
 required this.sessionId,

 });


 Map<String,dynamic> toJson(){

   return{

     "message":message,
     "session_id":sessionId,

   };


 }

}