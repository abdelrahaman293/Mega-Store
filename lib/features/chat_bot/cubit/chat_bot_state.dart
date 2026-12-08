part of 'chat_bot_cubit.dart';

abstract class ChatBotState{}


class ChatInitial extends ChatBotState{}


class ChatLoading extends ChatBotState{}


class ChatSuccess extends ChatBotState{}


class ChatFailure extends ChatBotState{


 String error;


 ChatFailure(this.error);


}