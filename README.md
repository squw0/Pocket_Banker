# Pocket Banker

Aplikacja mobilna do zarządzania portfelem inwestycyjnym (kryptowaluty, metale szlachetne) stworzona w technologii Flutter.

## Wymagania systemowe

- Flutter SDK (wersja 3.0.0 lub nowsza)
- Dart SDK
- Aktywne połączenie z internetem (do pobierania kursów i obsługi logowania)

## Konfiguracja

Wersja projektu dostarczona na nośniku zawiera wszystkie wymagane pliki konfiguracyjne (klucze API oraz konfigurację Firebase), które są niezbędne do prawidłowego działania aplikacji.

## Instrukcja uruchomienia

1. Skopiuj folder z projektem na dysk twardy komputera.
2. Otwórz terminal w głównym katalogu projektu.
3. Pobierz wymagane biblioteki komendą:
   flutter pub get
4. Uruchom aplikację komendą:
   flutter run

## Rozwiązywanie problemów (Ważne!)

Jeśli podczas uruchamiania wystąpi błąd (np. *"Your project path contains non-ASCII characters"* lub *"Cannot create link"*), wykonaj następujące kroki:

1. **Poprawna lokalizacja:**
   Upewnij się, że folder projektu znajduje się w ścieżce, która **nie zawiera spacji ani polskich znaków** (np. `ą`, `ś`, `ł`). System budowania Androida na Windows wymaga prostych ścieżek.
   * Źle: `C:\Users\Uczeń\Płyta Egzaminacyjna`
   * Dobrze: `C:\PocketBanker`

2. **Czyszczenie projektu:**
   Po skopiowaniu plików z płyty należy wyczyścić pliki tymczasowe poprzedniej kompilacji. Wpisz w terminalu:
   flutter clean
   flutter pub get
   flutter run