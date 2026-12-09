import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/widgets/app_state_view.dart';
import 'package:men_store/features/chat_bot/cubit/chat_bot_cubit.dart';

import '../widgets/chat_text_field.dart';
import '../widgets/message_bubble.dart';
import '../widgets/typing_indicator.dart';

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
      appBar: AppBar(title: const Text('Mega Store Assistant')),
      body: BlocConsumer<ChatBotCubit, ChatBotState>(
        listener: (context, state) {
          if (state is ChatFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("The assistant couldn't reply. Try again."),
              ),
            );
          }
        },
        builder: (context, state) {
          final messages = cubit.messages;
          return Column(
            children: [
              Expanded(
                child: messages.isEmpty
                    ? const AppStateView(
                        icon: Icons.support_agent_outlined,
                        message: 'Ask me about products, sizes or orders.',
                      )
                    // Reversed so the newest message is always in view.
                    : ListView.builder(
                        reverse: true,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        itemCount: messages.length,
                        itemBuilder: (context, index) => MessageBubble(
                          message: messages[messages.length - 1 - index],
                        ),
                      ),
              ),

              if (state is ChatLoading) const TypingIndicator(),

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
