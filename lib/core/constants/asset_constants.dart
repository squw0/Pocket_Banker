class AssetConstants {
  static const Map<String, List<Map<String, String>>> assetsByCategory = {
    'Crypto': [
      {
        'name': 'Bitcoin',
        'symbol': 'BTC',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/1/large/bitcoin.png',
      },
      {
        'name': 'Ethereum',
        'symbol': 'ETH',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/279/large/ethereum.png',
      },
      {
        'name': 'Solana',
        'symbol': 'SOL',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/4128/large/solana.png',
      },
      {
        'name': 'Cardano',
        'symbol': 'ADA',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/975/large/cardano.png',
      },
      {
        'name': 'Ripple',
        'symbol': 'XRP',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/44/large/xrp-symbol-white-128.png',
      },
      {
        'name': 'Polkadot',
        'symbol': 'DOT',
        'type': 'crypto',
        'image':
            'https://assets.coingecko.com/coins/images/12171/large/polkadot.png',
      },
    ],
    'Stocks': [
      {'name': 'Apple Inc.', 'symbol': 'AAPL', 'type': 'stock', 'image': ''},
      {'name': 'Microsoft', 'symbol': 'MSFT', 'type': 'stock', 'image': ''},
      {'name': 'Google', 'symbol': 'GOOGL', 'type': 'stock', 'image': ''},
      {'name': 'Amazon', 'symbol': 'AMZN', 'type': 'stock', 'image': ''},
      {'name': 'Tesla', 'symbol': 'TSLA', 'type': 'stock', 'image': ''},
      {'name': 'NVIDIA', 'symbol': 'NVDA', 'type': 'stock', 'image': ''},
    ],
    'Metals': [
      {
        'name': 'Gold',
        'symbol': 'XAU',
        'type': 'metal',
        'image': '',
        'unit': 'oz',
      }, // Uncja
      {
        'name': 'Silver',
        'symbol': 'XAG',
        'type': 'metal',
        'image': '',
        'unit': 'oz',
      }, // Uncja
      {
        'name': 'Platinum',
        'symbol': 'XPT',
        'type': 'metal',
        'image': '',
        'unit': 'oz',
      },
      {
        'name': 'Palladium',
        'symbol': 'XPD',
        'type': 'metal',
        'image': '',
        'unit': 'oz',
      },
      {
        'name': 'Copper',
        'symbol': 'HG',
        'type': 'metal',
        'image': '',
        'unit': 'lb',
      }, // Funt
      {
        'name': 'Aluminum',
        'symbol': 'AL',
        'type': 'metal',
        'image': '',
        'unit': 'ton',
      }, // Tona
    ],
    'ETF': [
      {'name': 'SPDR S&P 500', 'symbol': 'SPY', 'type': 'etf', 'image': ''},
      {'name': 'Invesco QQQ', 'symbol': 'QQQ', 'type': 'etf', 'image': ''},
      {
        'name': 'Vanguard Total Stock',
        'symbol': 'VTI',
        'type': 'etf',
        'image': '',
      },
      {'name': 'Russell 2000 ETF', 'symbol': 'IWM', 'type': 'etf', 'image': ''},
      {'name': 'Gold Shares', 'symbol': 'GLD', 'type': 'etf', 'image': ''},
      {'name': 'Emerging Markets', 'symbol': 'EEM', 'type': 'etf', 'image': ''},
    ],
    'Bonds': [
      {
        'name': 'US 10Y Treasury',
        'symbol': 'US10Y',
        'type': 'bond',
        'image': '',
      },
      {
        'name': 'US 2Y Treasury',
        'symbol': 'US02Y',
        'type': 'bond',
        'image': '',
      },
      {
        'name': 'Corporate Bond ETF',
        'symbol': 'LQD',
        'type': 'bond',
        'image': '',
      },
      {'name': 'High Yield Bond', 'symbol': 'HYG', 'type': 'bond', 'image': ''},
      {
        'name': 'Total Bond Market',
        'symbol': 'BND',
        'type': 'bond',
        'image': '',
      },
      {
        'name': 'Emerging Markets Bond',
        'symbol': 'EMB',
        'type': 'bond',
        'image': '',
      },
    ],
    'Commodities': [
      {
        'name': 'Crude Oil WTI',
        'symbol': 'CL',
        'type': 'commodity',
        'image': '',
        'unit': 'bbl',
      }, // Baryłka
      {
        'name': 'Natural Gas',
        'symbol': 'NG',
        'type': 'commodity',
        'image': '',
        'unit': 'MMBtu',
      },
      {
        'name': 'Corn',
        'symbol': 'ZC',
        'type': 'commodity',
        'image': '',
        'unit': 'bu',
      }, // Buszel
      {
        'name': 'Wheat',
        'symbol': 'ZW',
        'type': 'commodity',
        'image': '',
        'unit': 'bu',
      },
      {
        'name': 'Soybeans',
        'symbol': 'ZS',
        'type': 'commodity',
        'image': '',
        'unit': 'bu',
      },
      {
        'name': 'Cocoa',
        'symbol': 'CC',
        'type': 'commodity',
        'image': '',
        'unit': 'MT',
      }, // Tona metryczna
    ],
    'Forex': [
      {
        'name': 'Euro / US Dollar',
        'symbol': 'EUR/USD',
        'type': 'forex',
        'image': '',
      },
      {
        'name': 'British Pound / USD',
        'symbol': 'GBP/USD',
        'type': 'forex',
        'image': '',
      },
      {
        'name': 'USD / Japanese Yen',
        'symbol': 'USD/JPY',
        'type': 'forex',
        'image': '',
      },
      {
        'name': 'USD / Swiss Franc',
        'symbol': 'USD/CHF',
        'type': 'forex',
        'image': '',
      },
      {
        'name': 'USD / Canadian Dollar',
        'symbol': 'USD/CAD',
        'type': 'forex',
        'image': '',
      },
      {
        'name': 'Australian Dollar / USD',
        'symbol': 'AUD/USD',
        'type': 'forex',
        'image': '',
      },
    ],
    'Indices': [
      {'name': 'S&P 500', 'symbol': '^GSPC', 'type': 'index', 'image': ''},
      {'name': 'Dow Jones', 'symbol': '^DJI', 'type': 'index', 'image': ''},
      {'name': 'NASDAQ', 'symbol': '^IXIC', 'type': 'index', 'image': ''},
      {'name': 'Russell 2000', 'symbol': '^RUT', 'type': 'index', 'image': ''},
      {'name': 'FTSE 100', 'symbol': '^FTSE', 'type': 'index', 'image': ''},
      {'name': 'DAX', 'symbol': '^GDAXI', 'type': 'index', 'image': ''},
    ],
    'Mutual Funds': [
      {
        'name': 'Vanguard 500 Index',
        'symbol': 'VFIAX',
        'type': 'mutualfund',
        'image': '',
      },
      {
        'name': 'Fidelity 500',
        'symbol': 'FXAIX',
        'type': 'mutualfund',
        'image': '',
      },
      {
        'name': 'Vanguard Total Stock',
        'symbol': 'VTSAX',
        'type': 'mutualfund',
        'image': '',
      },
      {
        'name': 'Fidelity Contrafund',
        'symbol': 'FCNTX',
        'type': 'mutualfund',
        'image': '',
      },
      {
        'name': 'American Funds Growth',
        'symbol': 'AGTHX',
        'type': 'mutualfund',
        'image': '',
      },
      {
        'name': 'T. Rowe Price Blue Chip',
        'symbol': 'TRBCX',
        'type': 'mutualfund',
        'image': '',
      },
    ],
  };

  static List<Map<String, String>> getAllAssets() {
    return assetsByCategory.values.expand((element) => element).toList();
  }

  static List<String> getCategories() {
    return assetsByCategory.keys.toList();
  }
}
