# Product Manager

Aplikacja Flutter do zarządzania produktami. Funkcje AI zostały usunięte. Integracja wyszukiwania GitHub została również usunięta, aby uprościć zakres projektu.

## Funkcjonalności

### 🛍️ Zarządzanie Produktami
- Przeglądanie produktów z API DummyJSON
- Wyszukiwanie produktów
- Dodawanie produktów do zamówienia
- Wyświetlanie szczegółów produktu po tapnięciu na kartę

### 🧾 Zamówienia
- Dodawanie i zarządzanie pozycjami zamówienia
- Zmiana ilości, usuwanie pozycji, podsumowanie

### 📱 Interfejs Użytkownika
- Nowoczesny Material Design 3
- Responsywny layout
- Intuicyjna nawigacja
- Obsługa trybu ciemnego

<!-- Sekcja GitHub Search została usunięta, aby skupić się wyłącznie na zadaniu dotyczącym produktów i AI. -->

## Architektura

Aplikacja wykorzystuje **Clean Architecture** z wzorcem **BLoC** (Business Logic Component):

```
lib/
├── blocs/           # Logika biznesowa (BLoC)
│   ├── product/     # Zarządzanie produktami
│   └── order/       # Zarządzanie zamówieniami
├── models/          # Modele danych
├── services/        # Serwisy (API)
├── screens/         # Ekrany aplikacji
├── widgets/         # Komponenty UI
└── helpers/         # Narzędzia pomocnicze
```

## Wymagania

- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
  

## Instalacja

### 1. Klonowanie repozytorium
```bash
git clone <repository-url>
cd brain_forge_recruitment_task
```

### 2. Instalacja zależności
```bash
flutter pub get
```

### 3. (Opcjonalnie) Zmienne środowiskowe

Plik `.env.example` zawiera przykładowe wartości metadanych aplikacji. Jeśli chcesz je nadpisać, utwórz `.env`:

```bash
cp .env.example .env
```

Przykładowa zawartość:

```env
APP_NAME=Product Manager
APP_VERSION=1.0.0
```

Możesz wskazać inną ścieżkę pliku `.env` podczas uruchamiania (np. dla web) używając `--dart-define=ENV_FILE=ścieżka/do/pliku.env`.

### 4. Uruchomienie aplikacji
```bash
flutter run
```

Po uruchomieniu aplikacji korzystaj z zakładek „Produkty” oraz „Zamówienie”.

## Użytkowanie

### Przeglądanie Produktów
1. Otwórz zakładkę "Produkty"
2. Przeglądaj dostępne produkty
3. Użyj wyszukiwarki
4. Dodawaj produkty do zamówienia przyciskiem "+"

### Tworzenie Zamówienia
1. Przejdź do zakładki "Zamówienie"
2. Dodawaj produkty z listy produktów
3. Zarządzaj ilościami, usuwaj pozycje
4. Potwierdź zamówienie

### Zarządzanie Zamówieniem
- Zmieniaj ilości produktów
- Usuwaj niepotrzebne pozycje
- Sprawdzaj sumę zamówienia
- Czyść całe zamówienie

## Zależności

### Główne pakiety
- `flutter_bloc: ^9.1.1` - Zarządzanie stanem
- `equatable: ^2.0.5` - Porównywanie obiektów
- `http: ^1.2.2` - Komunikacja HTTP
- `flutter_dotenv: ^6.0.0` - Zmienne środowiskowe
- `get_it: ^9.0.5` - Iniekcja zależności
- `intl: ^0.20.2` - Lokalizacja i formatowanie

Opcjonalnie:
- `flutter_markdown: ^0.7.3` - Renderowanie Markdown (pakiet utrzymywany, ale nowsze wersje mogą wymagać aktualizacji zależności)

### API
- **DummyJSON API**: Źródło danych produktów

## Struktura Danych

### Product Model
```dart
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String? image;
  final String? category;
}
```

### Order Model
```dart
class OrderItem {
  final Product product;
  final int quantity;
  double get totalPrice => product.price * quantity;
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime createdAt;
}
```

## Rozwiązywanie Problemów

### Błędy API
- Sprawdź połączenie internetowe
- Sprawdź logi w konsoli Flutter

### Problemy z budowaniem
```bash
# Wyczyść cache
flutter clean
flutter pub get

# Sprawdź wersję Flutter
flutter doctor
```

<!-- Sekcja błędów AI została usunięta po usunięciu funkcji AI. -->

## Rozwój

### Dodawanie nowych funkcji
1. Utwórz odpowiednie eventy i stany w BLoC
2. Zaimplementuj logikę w BLoC
3. Zaktualizuj UI w odpowiednich ekranach
4. Dodaj testy jednostkowe

### Testowanie
```bash
# Uruchom testy
flutter test

# Analiza kodu
flutter analyze
```

Zawarte testy:
- Widget test: wyszukiwanie w `ProductsScreen` aktualizuje listę wyników
- Widget test: `ProductDetailScreen` wyświetla poprawnie tytuł, cenę i opis

## Licencja

Ten projekt jest dostępny na licencji MIT.

## Wsparcie

W przypadku problemów lub pytań, utwórz issue w repozytorium GitHub.

---

<!-- Uwaga dotycząca klucza Gemini usunięta po usunięciu funkcji AI. -->

## Struktura widgetów i importy

Refaktor podzielił duże pliki widgetów na mniejsze, wyspecjalizowane komponenty oraz dodał tzw. „barrel exports”, aby zachować dotychczasowe ścieżki importów.

### Order (zamówienie)
- Katalog: `lib/widgets/order/`
- Kluczowe komponenty: `order_empty_state.dart`, `order_items_list.dart`, `order_error_state.dart`, `order_confirmed_state.dart`, `order_summary_bar.dart`
- Barrel: `lib/widgets/order_widgets.dart`

Przykład importu (zalecany – przez barrel):
```dart
import 'package:ai_native/widgets/order_widgets.dart';

// Dostępne klasy: OrderEmptyState, OrderItemsList, OrderErrorState,
// OrderConfirmedState, OrderSummaryBar
```

Możesz też importować konkretny komponent bezpośrednio:
```dart
import 'package:ai_native/widgets/order/order_summary_bar.dart';
```

### Products (produkty)
- Katalog: `lib/widgets/products/`
- Kluczowe komponenty: `product_search_field.dart`, `search_results_info.dart`, `product_grid.dart`
- Barrel: `lib/widgets/products_widgets.dart`

Przykład importu (zalecany – przez barrel):
```dart
import 'package:ai_native/widgets/products_widgets.dart';

// Dostępne klasy m.in.: ProductSearchField, SearchResultsInfo, ProductGrid
```

Możesz ograniczyć eksportowane symbole:
```dart
import 'package:ai_native/widgets/products_widgets.dart' show ProductGrid, ProductSearchField;
```

### Wskazówki dotyczące importów
- Preferuj import przez „barrel”, aby uprościć ścieżki i utrzymać spójność.
- W przypadku użycia jednego, specyficznego komponentu możesz importować bezpośrednio z podkatalogu.
- Istniejące importy do `order_widgets.dart` i `products_widgets.dart` nadal działają – pliki pełnią rolę barrel eksportów.

### Motywacja refaktoru
- Lepsza czytelność i separacja odpowiedzialności.
- Łatwiejsze testowanie i ponowne użycie komponentów.
- Mniej konfliktów przy rozwoju wielu funkcji równolegle.
<!-- Sekcja GitHub została usunięta: repozytoria i serwis GitHub nie są już częścią aplikacji. -->
- Kliknij element, aby zobaczyć szczegóły
