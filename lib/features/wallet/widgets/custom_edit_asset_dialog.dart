import 'package:flutter/material.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/services/portfolio_service.dart';
import 'package:pocket_banker/features/wallet/widgets/custom_add_asset_dialog.dart';
import 'package:pocket_banker/features/wallet/widgets/asset_selector_view.dart';
import 'package:pocket_banker/features/wallet/widgets/transaction_history_view.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';

class EditAssetDialog extends StatefulWidget {
  final List<PortfolioAsset> assets;
  final Map<String, double> currentPrices;

  const EditAssetDialog({
    super.key,
    required this.assets,
    required this.currentPrices,
  });

  @override
  State<EditAssetDialog> createState() => _EditAssetDialogState();
}

class _EditAssetDialogState extends State<EditAssetDialog> {
  final PortfolioService _portfolioService = PortfolioService();

  String? _selectedAssetSymbol;
  List<PortfolioAsset> _assetHistory = [];
  bool _hasChanges = false;

  @override
  Widget build(BuildContext context) {
    if (_selectedAssetSymbol != null && _assetHistory.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() => _selectedAssetSymbol = null);
      });
      return const SizedBox();
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 700),
        child: _selectedAssetSymbol == null
            ? AssetSelectorView(
                assets: widget.assets,
                onClose: () => Navigator.of(context).pop(_hasChanges),
                onAssetSelected: (symbol, history) {
                  setState(() {
                    _selectedAssetSymbol = symbol;
                    _assetHistory = history;
                  });
                },
              )
            : TransactionHistoryView(
                history: _assetHistory,
                onBack: () => setState(() => _selectedAssetSymbol = null),
                onClose: () => Navigator.of(context).pop(_hasChanges),
                onEditItem: _editSingleAsset,
                onDeleteItem: _deleteSingleAsset,
              ),
      ),
    );
  }

  Future<void> _editSingleAsset(PortfolioAsset asset) async {
    final result = await showDialog<PortfolioAsset>(
      context: context,
      builder: (_) => AddAssetDialog(existingAsset: asset),
    );

    if (result != null) {
      await _portfolioService.updateAsset(result);
      if (mounted) {
        setState(() {
          _hasChanges = true;
          final idx = _assetHistory.indexWhere((a) => a.id == asset.id);
          if (idx != -1) {
            _assetHistory[idx] = result;
          }
        });
      }
    }
  }

  Future<void> _deleteSingleAsset(PortfolioAsset asset) async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    // Okno potwierdzenia
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.confirmDelete),
        content: Text(t.confirmDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(t.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await _portfolioService.removeAsset(asset.id);
    if (mounted) {
      setState(() {
        _hasChanges = true;
        _assetHistory.removeWhere((a) => a.id == asset.id);
      });

      if (_assetHistory.isEmpty) {
        if (mounted) Navigator.pop(context, true); // Wyjście i odświeżenie
      }
    }
  }
}
