import 'package:flutter/material.dart';

import '../widget/toast/app_toast.dart';

sealed class ErrorUtil {
  const ErrorUtil._();

  static Future<void> logError(Object exception, StackTrace stackTrace, {String? hint}) async {
    return;
  }

  static Never throwWithStackTrace(Object error, StackTrace stackTrace) => Error.throwWithStackTrace(error, stackTrace);

  static void showSnackBar(BuildContext context, Object message) => AppToast.show(context, '$message', variant: .error);
}
