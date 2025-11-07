import 'package:ai_native/l10n/app_localizations.dart';

// Maps product-related backend error messages to localized, user-friendly text.
String mapProductErrorMessage(String message, AppLocalizations l10n) {
  if (message.contains('Brak internetu') || message.contains('No internet')) {
    return l10n.noInternetMessage;
  }

  final lower = message.toLowerCase();
  if (lower.startsWith('błąd podczas ładowania produktów') ||
      lower.startsWith('failed to load products')) {
    final details = extractErrorDetails(message);
    return l10n.loadProductsError(details);
  }
  if (lower.startsWith('błąd podczas wyszukiwania') ||
      lower.startsWith('search failed')) {
    final details = extractErrorDetails(message);
    return l10n.searchError(details);
  }
  return message;
}

// Maps order-related error messages to localized, user-friendly text.
String mapOrderErrorMessage(String message, AppLocalizations l10n) {
  if (message.contains('Brak internetu') || message.contains('No internet')) {
    return l10n.noInternetMessage;
  }

  final lower = message.toLowerCase();
  if (lower.startsWith('błąd podczas przetwarzania zamówienia') ||
      lower.startsWith('order processing failed')) {
    final idx = message.indexOf(':');
    final details = idx != -1 && idx + 1 < message.length
        ? message.substring(idx + 1).trim()
        : message;
    return l10n.orderProcessError(details);
  }
  return message;
}

// Extracts detail text following a colon, used by error mappers.
String extractErrorDetails(String message) {
  final idx = message.indexOf(':');
  if (idx != -1 && idx + 1 < message.length) {
    return message.substring(idx + 1).trim();
  }
  return message;
}