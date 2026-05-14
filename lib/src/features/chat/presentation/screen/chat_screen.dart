import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/di/injection.dart';
import '../../../user_profile/domain/entities/user_profile_entity.dart';
import '../../../user_profile/domain/usecase/get_user_profile_use_case.dart';
import '../../domain/entities/message_entity.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_cubit_state.dart';
import '../widget/chat_input_widget.dart';
import '../widget/message_bubble_widget.dart';
import '../state/chat_screen_state.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({required this.chatId, required this.otherUid, required this.otherDisplayName, super.key});

  final String chatId;
  final String otherUid;
  final String otherDisplayName;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ChatScreenState {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_open()));
  }

  Future<void> _open() async {
    if (!mounted) {
      return;
    }
    final String uid = context.localSource.userID;
    if (uid.isEmpty) {
      return;
    }
    final UserProfileEntity? meProfile = await sl<GetUserProfileUseCase>()(uid: uid);
    final UserProfileEntity? otherProfile = await sl<GetUserProfileUseCase>()(uid: widget.otherUid);
    if (!mounted) {
      return;
    }
    if (meProfile == null) {
      return;
    }

    await context.read<ChatCubit>().openChat(
      chatId: widget.chatId,
      currentUid: uid,
      otherUid: widget.otherUid,
      senderDisplayName: meProfile.displayName,
      senderPhotoUrl: meProfile.photoUrl,
      receiverDisplayName: widget.otherDisplayName.trim().isNotEmpty ? widget.otherDisplayName : widget.otherUid,
      receiverPhotoUrl: otherProfile?.photoUrl,
    );
  }

  Future<void> _onSendTap() async {
    HapticFeedback.lightImpact();
    final String text = messageController.text;
    messageController.clear();
    await context.read<ChatCubit>().send(text);
  }

  Future<void> _maybeLoadOlder() async {
    final ChatCubit cubit = context.read<ChatCubit>();
    if (cubit.state.loadingOlder) {
      return;
    }
    await cubit.loadOlder();
  }

  @override
  Widget build(BuildContext context) {
    final Color outline = Theme.of(context).colorScheme.outline;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          widget.otherDisplayName.trim().isNotEmpty ? widget.otherDisplayName : widget.otherUid,
          style: context.textTheme.sfProDisplayW700s20,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification note) {
                if (note is ScrollUpdateNotification) {
                  final ScrollMetrics metrics = note.metrics;
                  if (metrics.pixels <= metrics.minScrollExtent + 80) {
                    unawaited(_maybeLoadOlder());
                  }
                }
                return false;
              },
              child: BlocConsumer<ChatCubit, ChatCubitState>(
                listenWhen: (ChatCubitState p, ChatCubitState c) =>
                    c.status.isError && (c.action == .send || c.action == .open) && c.errorMessage != p.errorMessage,
                listener: (BuildContext context, ChatCubitState s) {
                  if (s.errorMessage != null && s.errorMessage!.isNotEmpty) {
                    context.showErrorSnackBar(s.errorMessage!);
                  }
                },
                builder: (BuildContext context, ChatCubitState s) {
                  if (((s.status.isLoading && s.action == .open) || s.status.isInitial) && s.messages.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (s.status.isError && s.messages.isEmpty) {
                    return Center(child: Text(s.errorMessage ?? context.l10n.commonSomethingWrong));
                  }
                  final String uid = context.localSource.userID;
                  final int extras = (s.loadingOlder ? 1 : 0);
                  final int count = extras + s.messages.length;
                  return ListView.builder(
                    padding: .only(bottom: 12 + MediaQuery.paddingOf(context).bottom),
                    itemCount: count,
                    itemBuilder: (BuildContext context, int index) {
                      if (extras == 1 && index == 0) {
                        return Padding(
                          padding: const .symmetric(vertical: 8),
                          child: Text(
                            context.l10n.chatLoadingOlder,
                            textAlign: .center,
                            style: context.textTheme.interW400s12Grey500,
                          ),
                        );
                      }
                      final int messageIndex = index - extras;
                      final MessageEntity m = s.messages[s.messages.length - 1 - messageIndex];
                      return MessageBubbleWidget(message: m, currentUid: uid);
                    },
                  );
                },
              ),
            ),
          ),
          Divider(height: 1, thickness: 1, color: outline.withValues(alpha: 0.45)),
          BlocBuilder<ChatCubit, ChatCubitState>(
            builder: (BuildContext context, ChatCubitState s) {
              final bool busySend = s.status.isLoading && s.action == .send;
              return ChatInputWidget(
                controller: messageController,
                enabled: !busySend,
                onSend: busySend ? () {} : _onSendTap,
              );
            },
          ),
        ],
      ),
    );
  }
}
