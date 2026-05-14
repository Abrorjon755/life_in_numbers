import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../common/extensions/extensions.dart';
import '../../domain/entities/milestone_entity.dart';
import '../cubit/milestones_cubit.dart';
import '../cubit/milestones_cubit_state.dart';
import '../state/add_milestone_screen_state.dart';
import '../widget/milestone_category_l10n.dart';
import '../widget/milestone_icons.dart';

class AddMilestoneScreen extends StatefulWidget {
  const AddMilestoneScreen({super.key});

  @override
  State<AddMilestoneScreen> createState() => _AddMilestoneScreenState();
}

class _AddMilestoneScreenState extends AddMilestoneScreenState {
  DateTime _date = .now();
  MilestoneCategory _category = .personal;

  InputDecoration _fieldDecoration(
    BuildContext context, {
    required String label,
    String? hintText,
    String? errorText,
    Widget? suffixIcon,
  }) {
    final c = context.color;
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      errorText: errorText,
      labelStyle: context.textTheme.interW500s14.copyWith(fontSize: 12, fontWeight: .w500, color: c.grey500),
      hintStyle: context.textTheme.interW400s14Grey500,
      errorStyle: context.textTheme.interW400s12.copyWith(color: c.error),
      filled: true,
      fillColor: c.grey60,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: .circular(16),
        borderSide: BorderSide(color: c.grey300.withValues(alpha: 0.85)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(16),
        borderSide: BorderSide(color: c.grey300.withValues(alpha: 0.85)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(16),
        borderSide: BorderSide(color: c.primary, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: .circular(16),
        borderSide: BorderSide(color: c.error, width: 1.25),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: .circular(16),
        borderSide: BorderSide(color: c.error.withValues(alpha: .75)),
      ),
      contentPadding: const .symmetric(horizontal: 16, vertical: 16),
    );
  }

  String _dateSummary(BuildContext context, DateTime d) {
    final l10n = context.l10n;
    final DateTime now = .now();
    final DateTime a = DateTime(d.year, d.month, d.day);
    final DateTime b = DateTime(now.year, now.month, now.day);
    final int diff = b.difference(a).inDays;
    if (diff == 0) return l10n.addMilestoneToday;
    if (diff == 1) return l10n.addMilestoneYesterday;
    if (diff == -1) return l10n.addMilestoneTomorrow;
    return DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(d);
  }

  Future<void> _pickDate(BuildContext context) async {
    final c = context.color;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      builder: (BuildContext ctx, Widget? child) => Theme(
        data: Theme.of(ctx).copyWith(colorScheme: Theme.of(ctx).colorScheme.copyWith(primary: c.primary)),
        child: child!,
      ),
    );
    if (picked != null && mounted) {
      setState(() => _date = picked);
    }
  }

  Future<void> _save() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    final String t = titleController.text.trim();
    final String trimmedDesc = descriptionController.text.trim();
    await context.read<MilestonesCubit>().add(
      title: t,
      description: trimmedDesc.isEmpty ? null : trimmedDesc,
      date: _date,
      category: _category,
      iconName: defaultIconForCategory(_category),
    );
    if (!mounted) return;
    final MilestonesCubitState s = context.read<MilestonesCubit>().state;
    if (s.status.isSuccess && s.action == .add) {
      context.pop();
    }
  }

  Widget _sectionCard(
    BuildContext context, {
    required String title,
    String? subtitle,
    required List<Widget> children,
  }) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.color.cardSurface,
      borderRadius: .circular(18),
      border: Border.all(color: context.color.grey300.withValues(alpha: 0.88)),
    ),
    child: Padding(
      padding: const .all(18),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text(title, style: context.textTheme.interW600s14.copyWith(color: context.color.grey950)),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(subtitle, style: context.textTheme.interW400s12Grey500.copyWith(height: 1.35)),
          ],
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.color;
    final String datePrimary = _dateSummary(context, _date);
    final String dateSecondary = DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(_date);
    final double bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final double safeBottom = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(CupertinoIcons.xmark, color: c.grey950),
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: () => context.pop(),
        ),
        title: Text(l10n.addMilestoneTitle, style: context.textTheme.sfProDisplayW700s20),
        centerTitle: false,
      ),
      body: BlocListener<MilestonesCubit, MilestonesCubitState>(
        listenWhen: (MilestonesCubitState p, MilestonesCubitState c) => c.action == .add && c.status.isError,
        listener: (BuildContext context, MilestonesCubitState s) {
          if (s.errorMessage != null) context.showErrorSnackBar(s.errorMessage!);
        },
        child: BlocBuilder<MilestonesCubit, MilestonesCubitState>(
          buildWhen: (MilestonesCubitState p, MilestonesCubitState c) => p.status != c.status || p.action != c.action,
          builder: (BuildContext context, MilestonesCubitState state) {
            final bool saving = state.status.isLoading && state.action == .add;
            return Column(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  child: Form(
                    key: formKey,
                    child: CustomScrollView(
                      keyboardDismissBehavior: .onDrag,
                      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                      slivers: [
                        SliverPadding(
                          padding: .fromLTRB(20, 8, 20, 20 + bottomInset),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate.fixed([
                              Text(
                                l10n.addMilestoneLead,
                                style: context.textTheme.interW400s14Grey500.copyWith(height: 1.45),
                              ),
                              const SizedBox(height: 20),
                              _sectionCard(
                                context,
                                title: l10n.addMilestoneSectionDetails,
                                subtitle: l10n.addMilestoneSectionDetailsHint,
                                children: [
                                  TextFormField(
                                    controller: titleController,
                                    focusNode: titleFocusNode,
                                    textCapitalization: .sentences,
                                    enabled: !saving,
                                    textInputAction: .next,
                                    style: context.textTheme.interW400s16,
                                    decoration: _fieldDecoration(
                                      context,
                                      label: l10n.addMilestoneTitleLabel,
                                      hintText: l10n.addMilestoneTitleHint,
                                    ),
                                    validator: (String? value) {
                                      final String v = value?.trim() ?? '';
                                      if (v.isEmpty) {
                                        return l10n.addMilestoneTitleError;
                                      }
                                      return null;
                                    },
                                    onFieldSubmitted: (_) => descriptionFocusNode.requestFocus(),
                                  ),
                                  const SizedBox(height: 14),
                                  TextFormField(
                                    controller: descriptionController,
                                    focusNode: descriptionFocusNode,
                                    enabled: !saving,
                                    minLines: 3,
                                    maxLines: 6,
                                    textCapitalization: .sentences,
                                    textInputAction: .done,
                                    style: context.textTheme.interW400s16,
                                    decoration: _fieldDecoration(
                                      context,
                                      label: l10n.addMilestoneDescLabel,
                                      hintText: l10n.addMilestoneDescHint,
                                    ),
                                    onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              _sectionCard(
                                context,
                                title: l10n.addMilestoneWhenTitle,
                                children: [
                                  Material(
                                    color: c.grey60,
                                    borderRadius: .circular(16),
                                    child: InkWell(
                                      onTap: saving ? null : () => _pickDate(context),
                                      borderRadius: .circular(16),
                                      child: Padding(
                                        padding: const .symmetric(horizontal: 16, vertical: 14),
                                        child: Row(
                                          children: [
                                            Icon(Icons.calendar_month_outlined, size: 22, color: c.primary),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: .start,
                                                children: [
                                                  Text(
                                                    datePrimary,
                                                    style: context.textTheme.interW600s14.copyWith(color: c.grey950),
                                                  ),
                                                  if (datePrimary != dateSecondary)
                                                    Padding(
                                                      padding: const .only(top: 2),
                                                      child: Text(
                                                        dateSecondary,
                                                        style: context.textTheme.interW400s12Grey500,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            Icon(Icons.chevron_right_rounded, color: c.grey500),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.addMilestonePickDateHint,
                                    style: context.textTheme.interW400s12Grey500.copyWith(height: 1.35),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              _sectionCard(
                                context,
                                title: l10n.addMilestoneSectionCategory,
                                subtitle: l10n.addMilestoneSectionCategoryHint,
                                children: [
                                  SingleChildScrollView(
                                    scrollDirection: .horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: Row(
                                      children: MilestoneCategory.values.map((MilestoneCategory cat) {
                                        final bool selected = _category == cat;
                                        final IconData ic = milestoneIconData(defaultIconForCategory(cat));
                                        return Padding(
                                          padding: const .only(right: 8),
                                          child: FilterChip(
                                            avatar: Icon(ic, size: 18, color: selected ? c.white : c.grey950),
                                            label: Text(cat.localize(context.l10n)),
                                            selected: selected,
                                            onSelected: saving
                                                ? null
                                                : (_) {
                                                    setState(() => _category = cat);
                                                  },
                                            showCheckmark: false,
                                            labelStyle: context.textTheme.interW500s14.copyWith(
                                              color: selected ? c.white : c.grey950,
                                            ),
                                            backgroundColor: c.grey60,
                                            selectedColor: c.primary,
                                            side: BorderSide(
                                              color: selected ? c.primary : c.grey300.withValues(alpha: 0.95),
                                              width: selected ? 0 : 1,
                                            ),
                                            padding: const .symmetric(horizontal: 10, vertical: 8),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 120 + safeBottom),
                            ]),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Material(
                  color: context.color.scaffoldBackground,
                  elevation: 6,
                  shadowColor: c.black.withValues(alpha: context.theme.brightness == .light ? .08 : .45),
                  child: Padding(
                    padding: .fromLTRB(20, 10, 20, 10 + safeBottom),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: saving ? null : () => context.pop(),
                            style: OutlinedButton.styleFrom(
                              padding: const .symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                              side: BorderSide(color: c.grey300),
                            ),
                            child: Text(
                              l10n.addMilestoneCancel,
                              style: context.textTheme.interW600s14.copyWith(color: c.grey950),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: saving ? null : _save,
                            style: FilledButton.styleFrom(
                              backgroundColor: c.primary,
                              padding: const .symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: .circular(16)),
                              minimumSize: const Size(.infinity, 50),
                            ),
                            child: saving
                                ? SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: c.white),
                                  )
                                : Text(
                                    l10n.addMilestoneSave,
                                    style: context.textTheme.interW600s16.copyWith(color: c.white),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
