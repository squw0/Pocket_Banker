class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  static AppLocalizations of(String languageCode) {
    return AppLocalizations(languageCode);
  }

  // Helper
  bool get isPolish => languageCode == 'pl';

  // --- COMMON ACTIONS ---
  String get save => languageCode == 'pl' ? 'Zapisz' : 'Save';
  String get cancel => languageCode == 'pl' ? 'Anuluj' : 'Cancel';
  String get ok => languageCode == 'pl' ? 'OK' : 'OK';
  String get yes => languageCode == 'pl' ? 'Tak' : 'Yes';
  String get no => languageCode == 'pl' ? 'Nie' : 'No';
  String get loading => languageCode == 'pl' ? 'Ładowanie...' : 'Loading...';
  String get error => languageCode == 'pl' ? 'Błąd' : 'Error';
  String get success => languageCode == 'pl' ? 'Sukces' : 'Success';
  String get close => languageCode == 'pl' ? 'Zamknij' : 'Close';
  String get confirm => languageCode == 'pl' ? 'Potwierdź' : 'Confirm';
  String get delete => languageCode == 'pl' ? 'Usuń' : 'Delete';
  String get edit => languageCode == 'pl' ? 'Edytuj' : 'Edit';
  String get retry => languageCode == 'pl' ? 'Spróbuj ponownie' : 'Retry';

  // --- NAVIGATION & DRAWER ---
  String get home => languageCode == 'pl' ? 'Strona Główna' : 'Home';
  String get profile => languageCode == 'pl' ? 'Profil' : 'Profile';
  String get wallet => languageCode == 'pl' ? 'Portfel' : 'Wallet';
  String get settings => languageCode == 'pl' ? 'Ustawienia' : 'Settings';
  String get prices => languageCode == 'pl' ? 'Ceny' : 'Prices';
  String get social => languageCode == 'pl' ? 'Social' : 'Social';
  String get intro => languageCode == 'pl' ? 'Wprowadzenie' : 'Intro';
  String get user => languageCode == 'pl' ? 'Użytkownik' : 'User';

  // --- AUTHENTICATION ---
  // Login/Register Pages
  String get login => languageCode == 'pl' ? 'Zaloguj się' : 'Sign In';
  String get register => languageCode == 'pl' ? 'Zarejestruj się' : 'Sign Up';
  String get logout => languageCode == 'pl' ? 'Wyloguj' : 'Logout';
  String get email => languageCode == 'pl' ? 'Email' : 'Email';
  String get password => languageCode == 'pl' ? 'Hasło' : 'Password';
  String get confirmPassword =>
      languageCode == 'pl' ? 'Potwierdź hasło' : 'Confirm Password';
  String get forgotPassword =>
      languageCode == 'pl' ? 'Zapomniałeś hasła?' : 'Forgot Password?';
  String get rememberMe =>
      languageCode == 'pl' ? 'Zapamiętaj mnie' : 'Remember Me';
  String get welcomeBack =>
      languageCode == 'pl' ? 'Witaj ponownie' : 'Welcome Back';
  String get welcomeToPocketBanker => languageCode == 'pl'
      ? 'Witamy w Pocket Banker'
      : 'Welcome to Pocket Banker';
  String get createAccount =>
      languageCode == 'pl' ? 'Utwórz konto' : 'Create Account';
  String get manage => languageCode == 'pl'
      ? 'Zajmijmy się Twoimi finansami!'
      : 'Let\'s manage Your finances!';
  String get continueWith =>
      languageCode == 'pl' ? 'Lub kontynuuj z' : 'Or continue with';
  String get continueWithoutLogin => languageCode == 'pl'
      ? 'Kontynuuj bez logowania'
      : 'Continue without login';
  String get notAMember =>
      languageCode == 'pl' ? 'Nie masz konta?' : "Don't have an account?";
  String get alreadyHaveAccount =>
      languageCode == 'pl' ? 'Masz już konto?' : 'Already have an account?';
  String get signUpHere =>
      languageCode == 'pl' ? 'Zarejestruj się tutaj' : 'Sign up here';
  String get loginHere =>
      languageCode == 'pl' ? 'Zaloguj się tutaj' : 'Login here';
  String get signIn => languageCode == 'pl' ? 'Zaloguj się' : 'Sign In';
  String get signUp => languageCode == 'pl' ? 'Zarejestruj się' : 'Sign Up';
  String get getStarted => languageCode == 'pl' ? 'Rozpocznij' : 'Get Started';
  String get continueWithGoogle =>
      languageCode == 'pl' ? 'Kontynuuj z Google' : 'Continue with Google';

  // Logout Dialog
  String get logoutConfirmation => languageCode == 'pl'
      ? 'Czy na pewno chcesz się wylogować?'
      : 'Are you sure you want to logout?';
  String get logoutTitle => languageCode == 'pl' ? 'Wylogowanie' : 'Logout';

  // Auth Errors
  String get loginError =>
      languageCode == 'pl' ? 'Błąd logowania' : 'Login Error';
  String get registerError =>
      languageCode == 'pl' ? 'Błąd rejestracji' : 'Registration Error';
  String get weakPassword =>
      languageCode == 'pl' ? 'Hasło jest za słabe' : 'Password is too weak';
  String get weakPasswordMessage => languageCode == 'pl'
      ? 'Hasło musi mieć co najmniej 6 znaków'
      : 'Password must be at least 6 characters';
  String get emailAlreadyInUse =>
      languageCode == 'pl' ? 'Email już w użyciu' : 'Email Already in Use';
  String get emailAlreadyInUseMessage => languageCode == 'pl'
      ? 'To konto email jest już zarejestrowane'
      : 'This email is already registered';
  String get wrongPassword =>
      languageCode == 'pl' ? 'Nieprawidłowe hasło' : 'Wrong Password';
  String get wrongPasswordMessage => languageCode == 'pl'
      ? 'Podane hasło jest nieprawidłowe'
      : 'The password you entered is incorrect';
  String get userNotFound =>
      languageCode == 'pl' ? 'Użytkownik nie znaleziony' : 'User Not Found';
  String get userNotFoundMessage => languageCode == 'pl'
      ? 'Nie znaleziono konta z tym adresem email'
      : 'No account found with this email';
  String get invalidEmail =>
      languageCode == 'pl' ? 'Nieprawidłowy email' : 'Invalid Email';
  String get invalidEmailMessage => languageCode == 'pl'
      ? 'Proszę wprowadzić prawidłowy adres email'
      : 'Please enter a valid email address';
  String get networkError =>
      languageCode == 'pl' ? 'Błąd połączenia' : 'Network Error';
  String get networkErrorMessage => languageCode == 'pl'
      ? 'Sprawdź połączenie z internetem'
      : 'Please check your internet connection';
  String get tooManyAttempts =>
      languageCode == 'pl' ? 'Zbyt wiele prób' : 'Too Many Attempts';
  String get tooManyAttemptsMessage => languageCode == 'pl'
      ? 'Spróbuj ponownie za kilka minut'
      : 'Please try again in a few minutes';
  String get accountDisabled =>
      languageCode == 'pl' ? 'Konto zablokowane' : 'Account Disabled';
  String get accountDisabledMessage => languageCode == 'pl'
      ? 'To konto zostało wyłączone'
      : 'This account has been disabled';
  String get operationNotAllowed =>
      languageCode == 'pl' ? 'Operacja niedozwolona' : 'Operation Not Allowed';
  String get operationNotAllowedMessage => languageCode == 'pl'
      ? 'Ta operacja jest obecnie niedozwolona'
      : 'This operation is not allowed';
  String get unknownError =>
      languageCode == 'pl' ? 'Nieznany błąd' : 'Unknown Error';
  String get unknownErrorMessage => languageCode == 'pl'
      ? 'Wystąpił nieoczekiwany błąd'
      : 'An unexpected error occurred';
  String get passwordsDontMatch => languageCode == 'pl'
      ? 'Hasła się nie zgadzają!'
      : 'Passwords don\'t match!';

  // Auth Success
  String get loginSuccess =>
      languageCode == 'pl' ? 'Zalogowano pomyślnie!' : 'Login Successful!';
  String get loginSuccessMessage => languageCode == 'pl'
      ? 'Witaj ponownie w Pocket Banker'
      : 'Welcome back to Pocket Banker';
  String get registerSuccess =>
      languageCode == 'pl' ? 'Rejestracja udana!' : 'Registration Successful!';
  String get registerSuccessMessage => languageCode == 'pl'
      ? 'Twoje konto zostało utworzone'
      : 'Your account has been created';

  // Email Verification & Forgot Password
  String get emailNotVerified => languageCode == 'pl'
      ? 'Email nie został zweryfikowany'
      : 'Email Not Verified';
  String get emailNotVerifiedMessage => languageCode == 'pl'
      ? 'Musisz zweryfikować swój adres email przed zalogowaniem. Sprawdź swoją skrzynkę (również folder SPAM).'
      : 'You need to verify your email address before logging in. Check your inbox (including SPAM folder).';
  String get resendVerificationEmail => languageCode == 'pl'
      ? 'Wyślij ponownie email weryfikacyjny'
      : 'Resend Verification Email';
  String get verificationEmailSent => languageCode == 'pl'
      ? 'Email weryfikacyjny wysłany!'
      : 'Verification email sent!';
  String get failedToSendEmail => languageCode == 'pl'
      ? 'Nie udało się wysłać emaila'
      : 'Failed to send email';
  String get checkEmailForVerification => languageCode == 'pl'
      ? 'Konto utworzone! Sprawdź swoją skrzynkę email (również folder SPAM) i kliknij link weryfikacyjny, aby aktywować konto.'
      : 'Account created! Check your email inbox (including SPAM folder) and click the verification link to activate your account.';
  String get resetPassword =>
      languageCode == 'pl' ? 'Resetuj hasło' : 'Reset Password';
  String get sendResetLink =>
      languageCode == 'pl' ? 'Wyślij link resetujący' : 'Send Reset Link';
  String get backToLogin =>
      languageCode == 'pl' ? 'Powrót do logowania' : 'Back to Login';
  String get rememberPassword =>
      languageCode == 'pl' ? 'Pamiętasz hasło?' : 'Remember your password?';
  String get pleaseEnterEmail => languageCode == 'pl'
      ? 'Proszę wprowadzić email'
      : 'Please enter your email';
  String get passwordResetEmailSent => languageCode == 'pl'
      ? 'Email resetujący hasło został wysłany!'
      : 'Password Reset Email Sent!';
  String get checkEmailInstructions => languageCode == 'pl'
      ? 'Sprawdź swoją skrzynkę email i postępuj zgodnie z instrukcjami, aby zresetować hasło.'
      : 'Check your email inbox and follow the instructions to reset your password.';
  String get noUserFoundWithEmail => languageCode == 'pl'
      ? 'Nie znaleziono użytkownika z tym emailem'
      : 'No user found with this email';
  String get invalidEmailAddress => languageCode == 'pl'
      ? 'Nieprawidłowy adres email'
      : 'Invalid email address';
  String get tooManyRequests => languageCode == 'pl'
      ? 'Zbyt wiele prób. Spróbuj ponownie później'
      : 'Too many requests. Please try again later';
  String get errorOccurred => languageCode == 'pl'
      ? 'Wystąpił błąd. Spróbuj ponownie'
      : 'An error occurred. Please try again';

  // --- PROFILE ---
  String get editProfile =>
      languageCode == 'pl' ? 'Edytuj profil' : 'Edit Profile';
  String get changePhoto =>
      languageCode == 'pl' ? 'Zmień zdjęcie' : 'Change Photo';
  String get takePhoto => languageCode == 'pl' ? 'Zrób zdjęcie' : 'Take Photo';
  String get chooseFromGallery =>
      languageCode == 'pl' ? 'Wybierz z galerii' : 'Choose from Gallery';
  String get chooseAvatar =>
      languageCode == 'pl' ? 'Wybierz awatar' : 'Choose Avatar';
  String get firstName => languageCode == 'pl' ? 'Imię' : 'First Name';
  String get lastName => languageCode == 'pl' ? 'Nazwisko' : 'Last Name';
  String get bio => languageCode == 'pl' ? 'Opis' : 'Bio';
  String get editName =>
      languageCode == 'pl' ? 'Edytuj imię i nazwisko' : 'Edit Name';
  String get editBio => languageCode == 'pl' ? 'Edytuj opis' : 'Edit Bio';
  String get nickname => languageCode == 'pl' ? 'Nick' : 'Nickname';
  String get editNickname =>
      languageCode == 'pl' ? 'Edytuj nick' : 'Edit Nickname';
  String get enterNickname =>
      languageCode == 'pl' ? 'Wprowadź nick' : 'Enter your nickname';
  String get changeBackgroundColor =>
      languageCode == 'pl' ? 'Zmień kolor tła' : 'Change Background Color';
  String get chooseBackgroundColor =>
      languageCode == 'pl' ? 'Wybierz kolor tła' : 'Choose Background Color';
  String get noBioYet => languageCode == 'pl' ? 'Brak opisu.' : 'No bio yet.';
  String get profilePhotoUpdated => languageCode == 'pl'
      ? 'Zdjęcie profilowe zaktualizowane!'
      : 'Profile photo updated!';
  String get errorUploadingPhoto => languageCode == 'pl'
      ? 'Błąd przesyłania zdjęcia'
      : 'Error uploading photo';
  String get enterName => languageCode == 'pl'
      ? 'Podaj imię i nazwisko'
      : 'Enter first and last name';

  // --- WALLET ---
  String get totalValue =>
      languageCode == 'pl' ? 'Całkowita wartość' : 'Total Value';
  String get totalValueHeader =>
      languageCode == 'pl' ? 'Wartość całkowita' : 'Total Value';
  String get addAsset => languageCode == 'pl' ? 'Dodaj aktywo' : 'Add Asset';
  String get selectAsset =>
      languageCode == 'pl' ? 'Wybierz aktywo' : 'Select Asset';
  String get purchaseDate =>
      languageCode == 'pl' ? 'Data zakupu' : 'Purchase Date';
  String get purchasePrice =>
      languageCode == 'pl' ? 'Cena zakupu' : 'Purchase Price';
  String get quantity => languageCode == 'pl' ? 'Ilość' : 'Quantity';
  String get enterPrice =>
      languageCode == 'pl' ? 'Wprowadź cenę' : 'Enter price';
  String get enterQuantity =>
      languageCode == 'pl' ? 'Wprowadź ilość' : 'Enter quantity';
  String get pleaseEnterPrice =>
      languageCode == 'pl' ? 'Proszę wprowadzić cenę' : 'Please enter a price';
  String get pleaseEnterQuantity => languageCode == 'pl'
      ? 'Proszę wprowadzić ilość'
      : 'Please enter a quantity';
  String get pleaseEnterValidNumber => languageCode == 'pl'
      ? 'Proszę wprowadzić poprawną liczbę'
      : 'Please enter a valid number';
  String get assetAddedSuccessfully => languageCode == 'pl'
      ? 'Aktywo dodane pomyślnie'
      : 'Asset added successfully';
  String get assetRemoved =>
      languageCode == 'pl' ? 'Aktywo usunięte' : 'Asset removed';
  String get assetsRemoved =>
      languageCode == 'pl' ? 'Aktywa usunięte' : 'Assets removed';
  String get noAssetsInPortfolio => languageCode == 'pl'
      ? 'Brak aktywów w portfelu'
      : 'No assets in portfolio';
  String get addFirstAsset => languageCode == 'pl'
      ? 'Dodaj swoje pierwsze aktywo aby zacząć'
      : 'Add your first asset to get started';
  String get addAssetsToSeeChart => languageCode == 'pl'
      ? 'Dodaj aktywa aby zobaczyć wykres'
      : 'Add assets to see chart';
  String get asset => languageCode == 'pl' ? 'Aktywo' : 'Asset';
  String get price => languageCode == 'pl' ? 'Cena' : 'Price';
  String get current => languageCode == 'pl' ? 'Aktualna' : 'Current';
  String get units => languageCode == 'pl' ? 'jednostek' : 'units';
  String get loadingPrice =>
      languageCode == 'pl' ? 'Ładowanie ceny...' : 'Loading price...';
  String get unableToFetchPrice =>
      languageCode == 'pl' ? 'Nie można pobrać ceny' : 'Unable to fetch price';
  String get name => languageCode == 'pl' ? 'Nazwa' : 'Name';
  String get editAsset => languageCode == 'pl' ? 'Edytuj aktywo' : 'Edit Asset';
  String get confirmDelete =>
      languageCode == 'pl' ? 'Potwierdź usunięcie' : 'Confirm Delete';
  String get confirmDeleteMessage => languageCode == 'pl'
      ? 'Czy na pewno chcesz usunąć to aktywo?'
      : 'Are you sure you want to delete this asset?';
  String get assetUpdated => languageCode == 'pl'
      ? 'Aktywo zaktualizowane pomyślnie'
      : 'Asset updated successfully';
  String get positions => languageCode == 'pl' ? 'pozycji' : 'positions';
  String get quantityMustBePositive => languageCode == 'pl'
      ? 'Ilość musi być dodatnia'
      : 'Quantity must be positive';
  String get priceMustBePositive => languageCode == 'pl'
      ? 'Cena musi być dodatnia'
      : 'Price must be positive';
  String get metalQuantityInGrams =>
      languageCode == 'pl' ? 'Ilość w gramach (g)' : 'Quantity in grams (g)';
  String get cryptoQuantityInfo => languageCode == 'pl'
      ? 'Wprowadź ilość kryptowaluty'
      : 'Enter the amount of cryptocurrency';
  String get selectPurchaseDate =>
      languageCode == 'pl' ? 'Wybierz datę zakupu' : 'Select purchase date';
  String get sortBy => languageCode == 'pl' ? 'Sortuj według' : 'Sort by';
  String get editAssets =>
      languageCode == 'pl' ? 'Edytuj aktywa' : 'Edit Assets';
  String get value => languageCode == 'pl' ? 'Wartość' : 'Value';
  String get noDataForTimeframe => languageCode == 'pl'
      ? 'Brak danych dla tego zakresu czasowego'
      : 'No data available for this timeframe';
  String get selectAssetToEdit => languageCode == 'pl'
      ? 'Wybierz aktywo do edycji'
      : 'Select asset to edit';
  String get history => languageCode == 'pl' ? 'Historia' : 'History';
  String get totalPositions =>
      languageCode == 'pl' ? 'Łącznie pozycji' : 'Total positions';
  String get noAssetsToEdit =>
      languageCode == 'pl' ? 'Brak aktywów do edycji' : 'No assets to edit';

  // --- SETTINGS ---
  String get appearance => languageCode == 'pl' ? 'Wygląd' : 'Appearance';
  String get themeMode => languageCode == 'pl' ? 'Motyw' : 'Theme Mode';
  String get light => languageCode == 'pl' ? 'Jasny' : 'Light';
  String get dark => languageCode == 'pl' ? 'Ciemny' : 'Dark';
  String get language => languageCode == 'pl' ? 'Język' : 'Language';
  String get selectLanguage =>
      languageCode == 'pl' ? 'Wybierz język' : 'Select Language';
  String get languageChanged =>
      languageCode == 'pl' ? 'Język zmieniony' : 'Language changed';
  String get notifications =>
      languageCode == 'pl' ? 'Powiadomienia' : 'Notifications';
  String get notificationsEnabled =>
      languageCode == 'pl' ? 'Włączone' : 'Enabled';
  String get notificationsDisabled =>
      languageCode == 'pl' ? 'Wyłączone' : 'Disabled';
  String get privacyPolicy =>
      languageCode == 'pl' ? 'Polityka prywatności' : 'Privacy Policy';
  String get about => languageCode == 'pl' ? 'O aplikacji' : 'About';
  String get other => languageCode == 'pl' ? 'Inne' : 'Other';
  String get currency => languageCode == 'pl' ? 'Waluta' : 'Currency';
  String get information => languageCode == 'pl' ? 'Informacje' : 'Information';
  String get version => languageCode == 'pl' ? 'Wersja' : 'Version';
  String get aboutDescription => languageCode == 'pl'
      ? 'Twoje osobiste centrum finansowe. Zarządzaj wydatkami, śledź inwestycje i planuj przyszłość z łatwością.'
      : 'Your personal finance hub. Manage expenses, track investments, and plan your future with ease.';
  String get contact => languageCode == 'pl' ? 'Kontakt' : 'Contact Us';
  String get rightsReserved => languageCode == 'pl'
      ? 'Wszelkie prawa zastrzeżone'
      : 'All rights reserved';

  // --- TERMS & POLICY ---

  String get termsOfService =>
      languageCode == 'pl' ? 'Regulamin' : 'Terms of Service';
  String get termsAndConditions =>
      languageCode == 'pl' ? 'Regulaminem' : 'Terms and Conditions';
  String get acceptTerms => languageCode == 'pl'
      ? 'Przeczytałem i akceptuję'
      : 'I have read and agree to the';
  String get iAcceptThe => languageCode == 'pl'
      ? 'Zapoznałem się z '
      : 'I have read and agree to the ';
  String get pleaseAcceptTerms => languageCode == 'pl'
      ? 'Proszę zaakceptować Regulamin i Politykę Prywatności'
      : 'Please accept the Terms and Conditions and Privacy Policy';
  String get privacyPolicyInstrumental =>
      languageCode == 'pl' ? 'Polityką prywatności' : 'Privacy Policy';

  // --- PRICES & ASSETS ---
  // Categories
  String get crypto => languageCode == 'pl' ? 'Krypto' : 'Crypto';
  String get metals => languageCode == 'pl' ? 'Metale' : 'Metals';
  String get stocks => languageCode == 'pl' ? 'Akcje' : 'Stocks';
  String get stock => languageCode == 'pl' ? 'Akcje' : 'Stock';
  String get stockPage => languageCode == 'pl' ? 'Strona akcji' : 'Stock page';
  String get forex => languageCode == 'pl' ? 'Forex' : 'Forex';
  String get indices => languageCode == 'pl' ? 'Indeksy' : 'Indices';
  String get etfs => languageCode == 'pl' ? 'ETF-y' : 'ETFs';
  String get mutualFunds => languageCode == 'pl' ? 'Fundusze' : 'Mutual Funds';
  String get bonds => languageCode == 'pl' ? 'Obligacje' : 'Bonds';
  String get commodities => languageCode == 'pl' ? 'Surowce' : 'Commodities';

  // Asset Details
  String get performance => languageCode == 'pl' ? 'Wyniki' : 'Performance';
  String get change24h => languageCode == 'pl' ? 'Zmiana 24h' : '24h Change';
  String get changeMonthly =>
      languageCode == 'pl' ? 'Zmiana 30d' : 'Monthly Change';
  String get changeYearly =>
      languageCode == 'pl' ? 'Zmiana 1r' : 'Yearly Change';
  String get addToWatchlistComingSoon => languageCode == 'pl'
      ? 'Dodawanie do obserwowanych - wkrótce'
      : 'Add to watchlist - Coming soon';
  String get treasuryBond =>
      languageCode == 'pl' ? 'Obligacje Skarbowe' : 'Treasury Bond';
  String get corporateBond =>
      languageCode == 'pl' ? 'Obligacje Korporacyjne' : 'Corporate Bond';

  // Errors i Placeholders
  String get errorLoadingData => languageCode == 'pl'
      ? 'Błąd podczas ładowania danych.'
      : 'Error loading data.';
  String get noData =>
      languageCode == 'pl' ? 'Brak danych' : 'No data available';
  String get selectCategory =>
      languageCode == 'pl' ? 'Wybierz kategorię' : 'Select Category';
  String get pleaseSelectCategory => languageCode == 'pl'
      ? 'Proszę wybrać kategorię'
      : 'Please select a category';
  String get pleaseSelectAsset =>
      languageCode == 'pl' ? 'Proszę wybrać aktywo' : 'Please select an asset';

  // ASSET NAMES
  String get gold => languageCode == 'pl' ? 'Złoto' : 'Gold';
  String get silver => languageCode == 'pl' ? 'Srebro' : 'Silver';
  String get platinum => languageCode == 'pl' ? 'Platyna' : 'Platinum';
  String get palladium => languageCode == 'pl' ? 'Pallad' : 'Palladium';
  String get crudeOil => languageCode == 'pl' ? 'Ropa WTI' : 'Crude Oil WTI';
  String get naturalGas => languageCode == 'pl' ? 'Gaz Ziemny' : 'Natural Gas';
  String get copper => languageCode == 'pl' ? 'Miedź' : 'Copper';
  String get corn => languageCode == 'pl' ? 'Kukurydza' : 'Corn';
  String get wheat => languageCode == 'pl' ? 'Pszenica' : 'Wheat';
  String get soybeans => languageCode == 'pl' ? 'Soja' : 'Soybeans';
  String get cocoa => languageCode == 'pl' ? 'Kakao' : 'Cocoa';

  // Category Names (dropdowns/headers)
  String get catCrypto => languageCode == 'pl' ? 'Krypto' : 'Crypto';
  String get catMetals => languageCode == 'pl' ? 'Metale' : 'Metals';
  String get catStocks => languageCode == 'pl' ? 'Akcje' : 'Stocks';
  String get catEtf => languageCode == 'pl' ? 'ETF' : 'ETF';
  String get catBonds => languageCode == 'pl' ? 'Obligacje' : 'Bonds';
  String get catCommodities => languageCode == 'pl' ? 'Surowce' : 'Commodities';
  String get catForex => languageCode == 'pl' ? 'Forex' : 'Forex';
  String get catIndices => languageCode == 'pl' ? 'Indeksy' : 'Indices';
  String get catMutualFunds =>
      languageCode == 'pl' ? 'Fundusze' : 'Mutual Funds';
}
