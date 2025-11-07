import 'package:equatable/equatable.dart';
import '../../models/order.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderProcessing extends OrderState {
  const OrderProcessing();
}

class OrderLoaded extends OrderState {
  final List<OrderItem> items;
  final String? lastProcessedText;

  const OrderLoaded({
    required this.items,
    this.lastProcessedText,
  });

  double get totalAmount => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  OrderLoaded copyWith({
    List<OrderItem>? items,
    String? lastProcessedText,
  }) {
    return OrderLoaded(
      items: items ?? this.items,
      lastProcessedText: lastProcessedText ?? this.lastProcessedText,
    );
  }

  @override
  List<Object?> get props => [items, lastProcessedText];
}

class OrderError extends OrderState {
  final String message;
  final List<OrderItem> currentItems;

  const OrderError({
    required this.message,
    this.currentItems = const [],
  });

  @override
  List<Object?> get props => [message, currentItems];
}

class OrderConfirmed extends OrderState {
  final Order order;

  const OrderConfirmed(this.order);

  @override
  List<Object?> get props => [order];
}

class OrderHistoryLoaded extends OrderState {
  final List<Order> orders;

  const OrderHistoryLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

// Usunięto stan OrderTextProcessed powiązany z analizą AI