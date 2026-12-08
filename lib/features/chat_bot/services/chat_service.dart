import 'package:dio/dio.dart';

class ChatService{


 final Dio dio=Dio();


 Future<String>sendMessage({


 required String message,
 required String sessionId,


 })async{


   Response response=await dio.post(

       "https://abdelrahman06.app.n8n.cloud/webhook/customer_support",

       data:{

         "message":message,
         "session_id":sessionId

       }

   );


   return response.data["reply"];


 }


}