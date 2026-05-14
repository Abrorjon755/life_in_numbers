import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/extensions/extensions.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widget/button/custom_button.dart';
import '../../../../core/widget/custom_text_field.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_cubit_state.dart';
import '../state/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends LoginState {
  @override
  Widget build(BuildContext context) => BlocConsumer<AuthCubit, AuthCubitState>(
    listenWhen: (AuthCubitState previous, AuthCubitState current) => previous.status != current.status,
    listener: (BuildContext context, AuthCubitState state) {
      if (state.status.isError && state.action == .login) {
        context.showErrorSnackBar(state.errorMessage ?? context.l10n.authLoginErrorFallback);
      }

      if (state.status.isSuccess && state.action == .login) {
        GoRouterHelper(context).go(AppRouter.dashboard);
      }
    },
    builder: (BuildContext context, AuthCubitState state) => Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const .all(16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const SizedBox(height: 60),
              Text(context.l10n.authWelcomeTitle, style: context.textTheme.sfProDisplayW900s32),
              const SizedBox(height: 8),
              Text(
                context.l10n.authSignInSubtitle,
                style: context.textTheme.interW400s14.copyWith(color: context.color.grey500),
              ),
              const SizedBox(height: 30),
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
                title: context.l10n.authSignInButton,
                isDisabled: !isFormValid || state.status.isLoading,
                isLoading: state.status.isLoading && state.action == .login,
                onTap: onLoginTap,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () => GoRouterHelper(context).push(AppRouter.register),
                  child: Text(
                    context.l10n.authCreateAccountCta,
                    style: context.textTheme.interW600s14.copyWith(color: context.color.primary),
                  ),
                ),
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    ),
  );
}
