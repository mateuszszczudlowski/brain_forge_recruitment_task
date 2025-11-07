// Common formatting helpers used across widgets.

// Formats a time as HH:mm. Consider extending with locale if needed.
String formatTime(DateTime dateTime) {
  return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
}