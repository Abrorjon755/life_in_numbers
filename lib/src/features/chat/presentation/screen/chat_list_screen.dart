import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../cubit/chat_list_cubit.dart';
import '../cubit/chat_list_cubit_state.dart';
import '../widget/chat_tile_widget.dart';
import '../state/chat_list_screen_state.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ChatListScreenState {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_bootstrap()));
  }

  Future<void> _bootstrap() async {
    if (!mounted) {
      return;
    }
    final String uid = context.localSource.userID;
    context.read<ChatListCubit>().listenChats(uid: uid);
  }

  Future<void> _onRefresh(ChatListCubit cubit) async {
    final String uid = context.localSource.userID;
    if (uid.isNotEmpty) {
      cubit.listenChats(uid: uid);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.scaffoldBackground,
    appBar: AppBar(
      backgroundColor: context.color.scaffoldBackground,
      title: Text(context.l10n.chatTitle, style: context.textTheme.sfProDisplayW700s20),
      centerTitle: false,
    ),
    body: BlocConsumer<ChatListCubit, ChatListCubitState>(
      listenWhen: (ChatListCubitState previous, ChatListCubitState current) =>
          previous.status != current.status && current.status.isError,
      listener: (BuildContext context, ChatListCubitState s) {
        if (s.errorMessage != null && s.errorMessage!.isNotEmpty) {
          context.showErrorSnackBar(s.errorMessage!);
        }
      },
      builder: (BuildContext context, ChatListCubitState s) {
        if (s.status.isLoading && s.chats.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (s.chats.isEmpty) {
          return Center(
            child: Padding(
              padding: const .all(28),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.chat_bubble_outline_rounded, size: 52, color: context.color.grey300),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.chatListEmpty,
                    textAlign: .center,
                    style: context.textTheme.sfProDisplayW700s20.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.chatListEmptyHint,
                    textAlign: .center,
                    style: context.textTheme.interW400s14Grey500.copyWith(height: 1.35),
                  ),
                ],
              ),
            ),
          );
        }
        final ChatListCubit cubit = context.read<ChatListCubit>();
        return RefreshIndicator(
          onRefresh: () => _onRefresh(cubit),
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            itemCount: s.chats.length,
            separatorBuilder: (_, _) =>
                Divider(height: 1, thickness: 1, color: context.color.grey300.withValues(alpha: .72)),
            itemBuilder: (BuildContext ctx, int i) {
              final chat = s.chats[i];
              return ChatTileWidget(
                chat: chat,
                onTap: () => ctx.push(
                  AppRouter.chatConversationLocation(ctx.localSource.userID, chat.otherUid, chat.otherDisplayName),
                ),
              );
            },
          ),
        );
      },
    ),
  );
}
