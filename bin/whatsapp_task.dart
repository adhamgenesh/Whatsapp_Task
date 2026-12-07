import 'package:flutter/material.dart';

void main() => runApp(const MyApp());


const kGreen = Color(0xFF168C4B);
const kBlack = Color(0xFF181818);
const kGray = Color(0xFF232D36);
const kWhite = Color(0xFFFFFFFF);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: kBlack),
      home: const ChatScreen(),
    );
  }
}


class Message {
  final String text;
  final bool isMe; // true = outgoing, false = incoming
  Message(this.text, this.isMe);
}


class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<Message> _messages = [
    Message('Hello!', true),
    Message(
      'Hey! Have you ever thought about how random moments can sometimes '
          'turn into the best memories? It\'s like the universe loves to '
          'surprise us when we least expect it!',
      false,
    ),
  ];

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() => _messages.add(Message(text, true)));
    _controller.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChatAppBar(),
      body: Stack(
        children: [
          const Positioned.fill(child: ChatPattern()),
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scroll,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  itemCount: _messages.length,
                  itemBuilder: (_, i) => MessageBubble(message: _messages[i]),
                ),
              ),
              InputBar(controller: _controller, onSend: _send),
            ],
          ),
        ],
      ),
    );
  }
}


class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kBlack,
      elevation: 0,
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: kWhite, size: 20),
        onPressed: () {},
      ),
      title: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: kGray,
            child: Icon(Icons.person, color: kWhite), // image placeholder
          ),
          const SizedBox(width: 10),
          const Text(
            'John Safwat',
            style: TextStyle(
              color: kGreen,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.call_outlined, color: kGreen),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.videocam_outlined, color: kGreen),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: kGreen),
          onPressed: () {},
        ),
      ],
    );
  }
}


class MessageBubble extends StatelessWidget {
  final Message message;
  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;


    final radius = BorderRadius.only(
      topLeft: Radius.circular(isMe ? 16 : 0),
      topRight: Radius.circular(isMe ? 0 : 16),
      bottomLeft: const Radius.circular(16),
      bottomRight: const Radius.circular(16),
    );

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? kGray : kGreen,
          borderRadius: radius,
        ),
        child: Text(
          message.text,
          style: const TextStyle(color: kWhite, fontSize: 16),
        ),
      ),
    );
  }
}
class InputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const InputBar({super.key, required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                style: const TextStyle(color: kWhite, fontSize: 12),
                onSubmitted: (_) => onSend(),
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: const TextStyle(color: kWhite, fontSize: 12),
                  prefixIcon: const Icon(Icons.camera_alt_outlined,
                      color: kGreen), // prefix icon
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send_outlined, color: kGreen),
                    onPressed: onSend,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: kGreen, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: kGreen, width: 1),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Circular elevated mic button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: kGreen,
                foregroundColor: kWhite,
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
                elevation: 6,
              ),
              child: const Icon(Icons.mic, color: kWhite),
            ),
          ],
        ),
      ),
    );
  }
}


class ChatPattern extends StatelessWidget {
  const ChatPattern({super.key});

  static const _icons = [
    Icons.chat_bubble_outline,
    Icons.favorite_border,
    Icons.camera_alt_outlined,
    Icons.phone_outlined,
    Icons.mic_none,
    Icons.emoji_emotions_outlined,
    Icons.star_border,
    Icons.location_on_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
        ),
        itemCount: 200,
        itemBuilder: (_, i) => Icon(
          _icons[(i * 3 + i ~/ 7) % _icons.length],
          size: 22,
          color: kWhite.withOpacity(0.05),
        ),
      ),
    );
  }
}