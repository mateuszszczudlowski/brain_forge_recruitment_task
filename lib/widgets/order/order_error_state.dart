import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/helpers/error_messages.dart';

class OrderErrorState extends StatelessWidget {
  const OrderErrorState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            l10n.errorTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(mapOrderErrorMessage(message, l10n), textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}