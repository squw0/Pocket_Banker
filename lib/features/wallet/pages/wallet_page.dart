import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/models/grouped_asset.dart';
import 'package:pocket_banker/services/portfolio_service.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_header.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_chart_section.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_assets_list.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_action_buttons.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_sort_header.dart';
import 'package:pocket_banker/features/wallet/widgets/custom_add_asset_dialog.dart';
import 'package:pocket_banker/features/wallet/widgets/custom_edit_asset_dialog.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_timeframe_selector.dart';

class WalletPage extends StatefulWidget {
  final bool showAppBar;
  const WalletPage({super.key, this.showAppBar = false});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final PortfolioService _portfolioService = PortfolioService();
  List<PortfolioAsset> _rawAssets = [];
  bool _isLoading = true;
  String _selectedTimeframe = '1D';
  String _sortBy = 'price';
  bool _sortAscending = false;

  Map<String, AssetMarketData> _marketData = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final assets = await _portfolioService.getPortfolioAssets();
      final marketData = await _portfolioService.getCurrentMarketData(assets);

      if (mounted) {
        setState(() {
          _rawAssets = assets;
          _marketData = marketData;
          _isLoading = false;
          if (!_isTimeframeAvailable(_selectedTimeframe)) {
            _selectedTimeframe = '1D';
          }
        });
      }
    } catch (e) {
      debugPrint("Error loading wallet data: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<GroupedAsset> _getGroupedAssets() {
    Map<String, List<PortfolioAsset>> groups = {};
    for (var asset in _rawAssets) {
      if (!groups.containsKey(asset.assetSymbol)) {
        groups[asset.assetSymbol] = [];
      }
      groups[asset.assetSymbol]!.add(asset);
    }
    List<GroupedAsset> result = [];
    groups.forEach((symbol, list) {
      double totalQty = list.fold(0.0, (sum, a) => sum + a.quantity);
      double totalCost = list.fold(
        0.0,
        (sum, a) => sum + (a.purchasePrice * a.quantity),
      );

      // Odwołanie do .price w obiekcie AssetMarketData
      double price = _marketData[symbol]?.price ?? list.first.purchasePrice;

      result.add(
        GroupedAsset(
          symbol: symbol,
          name: list.first.assetName,
          type: list.first.assetType,
          imageUrl: list.first.imageUrl ?? '',
          totalQuantity: totalQty,
          avgPurchasePrice: totalQty > 0 ? totalCost / totalQty : 0.0,
          currentPrice: price,
        ),
      );
    });
    result.sort((a, b) {
      int cmp = _sortBy == 'asset'
          ? a.name.compareTo(b.name)
          : a.totalValue.compareTo(b.totalValue);
      return _sortAscending ? cmp : -cmp;
    });
    return result;
  }

  bool _isTimeframeAvailable(String timeframe) {
    if (_rawAssets.isEmpty) return timeframe == '1D';
    DateTime earliest = _rawAssets
        .map((e) => e.purchaseDate)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    final diff = DateTime.now().difference(earliest).inDays;
    if (timeframe == '1W') return diff >= 7;
    if (timeframe == '1M') return diff >= 30;
    if (timeframe == '1Y') return diff >= 365;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final body = _isLoading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            child: Column(
              children: [
                WalletHeader(totalValue: _calculateTotalValue()),
                WalletChartSection(
                  assets: _rawAssets,
                  marketData: _marketData, // Przekazujemy pełne dane rynkowe
                  timeframe: _selectedTimeframe,
                  isLoading: false,
                ),
                const SizedBox(height: 16),
                WalletTimeframeSelector(
                  selectedTimeframe: _selectedTimeframe,
                  onTap: (tf) => setState(() => _selectedTimeframe = tf),
                  isTimeframeAvailable: _isTimeframeAvailable,
                ),
                const SizedBox(height: 16),
                WalletActionButtons(
                  onAdd: () async {
                    final result = await showDialog(
                      context: context,
                      builder: (_) => const AddAssetDialog(),
                    );
                    if (result != null) {
                      await _portfolioService.addAsset(result);
                      await _loadData();
                    }
                  },
                  onEdit: () async {
                    // Konwersja AssetMarketData na Map<String, double> dla dialogu
                    final pricesMap = _marketData.map(
                      (k, v) => MapEntry(k, v.price),
                    );

                    final hasChanges = await showDialog<bool>(
                      context: context,
                      builder: (_) => EditAssetDialog(
                        assets: _rawAssets,
                        currentPrices: pricesMap,
                      ),
                    );
                    if (hasChanges == true) {
                      await _loadData();
                    }
                  },
                ),
                const SizedBox(height: 24),
                if (_rawAssets.isNotEmpty)
                  WalletSortHeader(
                    sortBy: _sortBy,
                    sortAscending: _sortAscending,
                    onSort: (s) => setState(() {
                      if (_sortBy == s) {
                        _sortAscending = !_sortAscending;
                      } else {
                        _sortBy = s;
                        _sortAscending = s == 'asset';
                      }
                    }),
                  ),
                WalletAssetsList(
                  groupedAssets: _getGroupedAssets(),
                  marketData: _marketData, // Przekazujemy dane do listy
                ),
                const SizedBox(height: 32),
              ],
            ),
          );

    return widget.showAppBar
        ? Scaffold(
            backgroundColor: Theme.of(context).colorScheme.surface,
            appBar: AppBar(
              title: Text(t.wallet),
              centerTitle: true,
              elevation: 0,
              backgroundColor: Colors.transparent,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: body,
          )
        : body;
  }

  double _calculateTotalValue() => _rawAssets.fold(
    0.0,
    (sum, a) =>
        // Używamy .price z AssetMarketData
        sum +
        (_marketData[a.assetSymbol]?.price ?? a.purchasePrice) * a.quantity,
  );
}
