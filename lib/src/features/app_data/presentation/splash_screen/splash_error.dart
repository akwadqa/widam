import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/submit_button.dart';
import '../../../../network/exception/dio_exceptions.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// Shown over the splash when the app can't load its start data.
class SplashError extends StatelessWidget {
  const SplashError({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final message = error is DioException || error is AppException
        ? error.toString()
        : S.of(context).requestError;
    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message,
                  textAlign: TextAlign.center,
                  style:
                      AppTextStyles.medium13.copyWith(color: AppColors.crimson)),
              const SizedBox(height: 16),
              SubmitButton(text: S.of(context).tryAgain, onPressed: onRetry),
            ],
          ),
        ),
      ),
    );
  }
}
