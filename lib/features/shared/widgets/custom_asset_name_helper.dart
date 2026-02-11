import '../../../core/utils/app_localizations.dart';

class AssetNameHelper {
  static String getTranslatedName(
    String symbol,
    String originalName,
    AppLocalizations t,
    String assetType,
  ) {
    if (assetType == 'crypto') {
      return originalName;
    }

    // Mapowanie symboli na tłumaczenia dla innych typów
    switch (symbol.toUpperCase()) {
      // Metale
      case 'XAU':
        return t.gold;
      case 'XAG':
        return t.silver;
      case 'XPT':
        return t.platinum;
      case 'XPD':
        return t.palladium;

      // Surowce
      case 'CL':
        return t.crudeOil;
      case 'NG':
        return t.naturalGas;
      case 'HG':
        return t.copper;
      case 'ZC':
        return t.corn;
      case 'ZW':
        return t.wheat;
      case 'ZS':
        return t.soybeans;
      case 'CC':
        return t.cocoa;

      default:
        if (originalName.contains('Treasury Bond')) {
          return '${t.treasuryBond} ($symbol)';
        }
        if (originalName.contains('Corporate Bond')) {
          return '${t.corporateBond} ($symbol)';
        }

        return originalName;
    }
  }
}
