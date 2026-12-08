import 'package:bloc/bloc.dart';
import 'package:men_store/features/chat_bot/models/chat_message_model.dart';
import 'package:men_store/features/chat_bot/services/chat_service.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

part 'chat_bot_state.dart';

class ChatBotCubit extends Cubit<ChatBotState> {
  ChatBotCubit() : super(ChatInitial());

  final ChatService service = ChatService();

  List<ChatMessageModel> messages = [];

  String sessionId = const Uuid().v4();

  Future<void> sendMessage(String message) async {
    try {
      messages.add(ChatMessageModel(message: message, isUser: true));

      emit(ChatLoading());

      String reply = await service.sendMessage(
        message: message,

        sessionId: sessionId,
      );

      messages.add(ChatMessageModel(message: reply, isUser: false));

      emit(ChatSuccess());
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }
}
