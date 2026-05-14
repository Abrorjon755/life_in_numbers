import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/extensions/extensions.dart';
import '../bloc/auth_cubit.dart';
import '../screen/register_screen.dart';

abstract class RegisterState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    emailController.addListener(_onChanged);
    passwordController.addListener(_onChanged);
  }

  @override
  void dispose() {
    emailController
      ..removeListener(_onChanged)
      ..dispose();
    passwordController
      ..removeListener(_onChanged)
      ..dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  void _onChanged() => setState(() {});

  bool get isFormValid => emailController.text.trim().isNotEmpty && passwordController.text.length >= 6;

  Future<void> onRegisterTap() async {
    if (!isFormValid) return;
    context.hideKeyboard();
    await context.read<AuthCubit>().register(email: emailController.text.trim(), password: passwordController.text);
  }
}
