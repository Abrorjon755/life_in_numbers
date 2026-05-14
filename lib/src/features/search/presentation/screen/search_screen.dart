import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_cubit_state.dart';
import '../../domain/entities/search_user_result_entity.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.scaffoldBackground,
    appBar: AppBar(
      backgroundColor: context.color.scaffoldBackground,
      title: TextField(
        controller: _q,
        autofocus: true,
        style: context.textTheme.interW500s16,
        decoration: InputDecoration(
          hintText: context.l10n.searchScreenHint,
          border: .none,
          hintStyle: context.textTheme.interW400s14Grey500,
        ),
        onChanged: (String v) => context.read<SearchCubit>().search(v),
      ),
    ),
    body: BlocBuilder<SearchCubit, SearchCubitState>(
      builder: (BuildContext context, SearchCubitState s) {
        if (s.status.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (s.status.isError && s.errorMessage != null) {
          return Center(child: Text(s.errorMessage!, style: context.textTheme.interW400s14));
        }
        return ListView.separated(
          padding: const .all(16),
          itemCount: s.results.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (BuildContext context, int i) {
            final SearchUserResultEntity u = s.results[i];
            if (u.uid == context.localSource.userID) {
              return const SizedBox.shrink();
            }
            return ListTile(
              title: Text('@${u.username}', style: context.textTheme.interW600s14),
              subtitle: Text(u.displayName, style: context.textTheme.interW400s14Grey500),
              onTap: () => context.push(AppRouter.userProfilePath(u.uid)),
            );
          },
        );
      },
    ),
  );
}
