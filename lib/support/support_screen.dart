import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final Dio dio = Dio();

  final String webhookUrl =
      "https://haninkamal.app.n8n.cloud/webhook/customer-support";

  final String sessionId = const Uuid().v4();

  bool loading = false;

  final List<Map<String, dynamic>> messages = [
    {
      "text":
      "Hello 👋\nI'm your customer support assistant.\nHow can I help you today?",
      "isUser": false,
    }
  ];

  Future<void> sendMessage() async {
    if (controller.text.trim().isEmpty) return;

    final String userMessage = controller.text.trim();

    setState(() {
      messages.add({
        "text": userMessage,
        "isUser": true,
      });
      loading = true;
    });

    controller.clear();
    scrollDown();

    try {
      final response = await dio.post(
        webhookUrl,
        data: {
          "message": userMessage,
          "session_id": sessionId,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.data}");
      print("Type: ${response.data.runtimeType}");

      String reply;

      if (response.data is Map<String, dynamic>) {
        reply = response.data["reply"]?.toString() ?? "No reply received.";
      } else if (response.data is String) {
        reply = response.data.toString();
      } else {
        reply = "Unexpected response from server.";
      }

      setState(() {
        messages.add({
          "text": reply,
          "isUser": false,
        });
        loading = false;
      });

      scrollDown();
    } on DioException catch (e) {
      print("Dio Error: ${e.response?.data}");

      setState(() {
        messages.add({
          "text": e.response?.data.toString() ?? e.message ?? "Network Error",
          "isUser": false,
        });
        loading = false;
      });

      scrollDown();
    } catch (e) {
      print(e);

      setState(() {
        messages.add({
          "text": e.toString(),
          "isUser": false,
        });
        loading = false;
      });

      scrollDown();
    }
  }

  void scrollDown() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget chatBubble(Map<String, dynamic> message) {
    final bool isUser = message["isUser"];

    return Align(
      alignment:
      isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * .75,
        ),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          message["text"].toString(),
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Customer Support"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return chatBubble(messages[index]);
              },
            ),
          ),
          if (loading)
            const Padding(
              padding: EdgeInsets.all(10),
              child: CircularProgressIndicator(),
            ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => sendMessage(),
                      decoration: InputDecoration(
                        hintText: "Type your message...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    radius: 28,
                    child: IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: loading ? null : sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}