import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/features/chat_bot/cubit/chat_bot_cubit.dart';

import '../widgets/chat_text_field.dart';
import '../widgets/message_bubble.dart';

class ChatBotView extends StatefulWidget {
  const ChatBotView({super.key});

  @override
  State<ChatBotView> createState() => _ChatBotViewState();
}

class _ChatBotViewState extends State<ChatBotView> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatBotCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mega Store Assistant"),
        centerTitle: true,
      ),
      body: BlocConsumer<ChatBotCubit, ChatBotState>(
        listener: (context, state) {
          if (state is ChatFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: BlocBuilder<ChatBotCubit, ChatBotState>(
                  builder: (context, state) {
                    return ListView.builder(
                      padding: const EdgeInsets.only(top: 15),
                      itemCount: cubit.messages.length,
                      itemBuilder: (context, index) {
                        return MessageBubble(message: cubit.messages[index]);
                      },
                    );
                  },
                ),
              ),

              if (state is ChatLoading)
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: CircularProgressIndicator(),
                ),

              ChatTextField(
                controller: controller,
                onSend: () {
                  if (controller.text.isNotEmpty) {
                    cubit.sendMessage(controller.text);

                    controller.clear();
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
