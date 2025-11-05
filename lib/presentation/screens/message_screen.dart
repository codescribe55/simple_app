import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/message_bloc/message_bloc.dart';
import '../../bloc/message_bloc/message_event.dart';
import '../../bloc/message_bloc/message_state.dart';

class MessageScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Message App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(labelText: "Enter message"),
            ),
            const SizedBox(height: 10),
            BlocConsumer<MessageBloc, MessageState>(
              listener: (context, state) {
                if (state is MessageSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Message saved successfully!")));
                  controller.clear();
                }
                if (state is MessageFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: ${state.error}")));
                }
              },
              builder: (context, state) {
                if (state is MessageLoading) {
                  return CircularProgressIndicator();
                }
                return ElevatedButton(
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isNotEmpty) {
                      context.read<MessageBloc>().add(AddMessageEvent(text));
                    }
                  },
                  child: Text("Send"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
