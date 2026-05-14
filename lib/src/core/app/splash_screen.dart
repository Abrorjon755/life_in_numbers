import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../common/extensions/extensions.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.scaffoldBackground,
    body: SafeArea(
      child: SizedBox(
        width: .infinity,
        child: Column(
          crossAxisAlignment: .center,
          children: [
            const Spacer(flex: 7),
            Column(
              mainAxisSize: .min,
              children: [
                Icon(CupertinoIcons.clock, size: 56, color: context.color.primary, semanticLabel: 'Life in Numbers'),
                const SizedBox(height: 14),
                Text('Life in Numbers', textAlign: .center, style: context.textTheme.sfProDisplayW900s30),
              ],
            ),
            const Spacer(flex: 6),
            Semantics(
              label: context.l10n.commonLoading,
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: context.color.primary,
                  strokeWidth: 2.7,
                  strokeCap: .round,
                  backgroundColor: context.color.primary.withValues(alpha: .18),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    ),
  );
}
