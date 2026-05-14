import 'package:flutter/material.dart';

import '../screen/chat_screen.dart';

abstract class ChatScreenState extends State<ChatScreen> {
  late TextEditingController messageController;

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }
}
