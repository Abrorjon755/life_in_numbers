import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widget/button/custom_button.dart';
import '../../../../core/widget/custom_text_field.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_cubit_state.dart';
import '../state/register_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends RegisterState {
  @override
  Widget build(BuildContext context) => BlocConsumer<AuthCubit, AuthCubitState>(
    listenWhen: (AuthCubitState previous, AuthCubitState current) => previous.status != current.status,
    listener: (BuildContext context, AuthCubitState state) {
      if (state.status.isError && state.action == .register) {
        context.showErrorSnackBar(state.errorMessage ?? context.l10n.authRegisterErrorFallback);
      }

      if (state.status.isSuccess && state.action == .register) {
        GoRouterHelper(context).go(AppRouter.onboarding);
      }
    },
    builder: (BuildContext context, AuthCubitState state) => Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back),
          color: context.color.grey950,
          onPressed: () => GoRouterHelper(context).pop(),
        ),
        title: Text(context.l10n.authRegisterTitle, style: context.textTheme.sfProDisplayW700s20),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const .all(16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                context.l10n.authRegisterSubtitle,
                style: context.textTheme.interW400s14.copyWith(color: context.color.grey500),
              ),
              const SizedBox(height: 24),
              Text(
                context.l10n.authEmailLabel,
                style: context.textTheme.interW400s14.copyWith(color: context.color.grey500),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: emailController,
                focusNode: emailFocusNode,
                keyboardType: .emailAddress,
                fillColor: context.color.grey60,
                style: context.textTheme.interW500s14,
                hintText: context.l10n.authEmailHint,
                hintTextStyle: context.textTheme.interW600s14.copyWith(color: context.color.grey500),
                focusedBorderColor: context.color.primary,
                borderRadius: 56,
                contentPadding: const .symmetric(vertical: 14, horizontal: 16),
                hideErrorMessage: false,
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.authPasswordLabel,
                style: context.textTheme.interW400s14.copyWith(color: context.color.grey500),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: passwordController,
                focusNode: passwordFocusNode,
                isObscureText: true,
                fillColor: context.color.grey60,
                style: context.textTheme.interW500s14,
                hintText: '••••••••',
                hintTextStyle: context.textTheme.interW600s14.copyWith(color: context.color.grey500),
                focusedBorderColor: context.color.primary,
                borderRadius: 56,
                contentPadding: const .symmetric(vertical: 14, horizontal: 16),
                hideErrorMessage: false,
              ),
              const Spacer(),
              CustomButton(
                title: context.l10n.authRegisterButton,
                isDisabled: !isFormValid || state.status.isLoading,
                isLoading: state.status.isLoading && state.action == .register,
                onTap: onRegisterTap,
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    ),
  );
}
