import 'package:flutter/material.dart';
import 'package:pocket_banker/core/constants/asset_constants.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/services/portfolio_service.dart';
import 'package:pocket_banker/features/wallet/widgets/add_asset_form.dart';

class AddAssetDialog extends StatefulWidget {
  final PortfolioAsset? existingAsset;
  const AddAssetDialog({super.key, this.existingAsset});
  @override
  State<AddAssetDialog> createState() => _AddAssetDialogState();
}

class _AddAssetDialogState extends State<AddAssetDialog> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final PortfolioService _portfolioService = PortfolioService();

  DateTime _selectedDate = DateTime.now();
  String? _selectedCategory;
  String _selectedAsset = '';
  String _selectedSymbol = '';
  String _selectedType = '';
  String _selectedImageUrl = '';
  bool _isLoadingPrice = false;
  Timer? _debounceTimer;
  static final Map<String, double> _priceCache = {};

  @override
  void initState() {
    super.initState();
    if (widget.existingAsset != null) {
      final asset = widget.existingAsset!;
      _selectedDate = asset.purchaseDate;
      _selectedAsset = asset.assetName;
      _selectedSymbol = asset.assetSymbol;
      _selectedType = asset.assetType;
      _selectedImageUrl = asset.imageUrl ?? '';
      _selectedCategory = _mapTypeToCategory(asset.assetType);
      _quantityController.text = asset.quantity.toString();
      final rate = Provider.of<CurrencyProvider>(
        context,
        listen: false,
      ).exchangeRate;
      _priceController.text = (asset.purchasePrice * rate).toStringAsFixed(2);
    }
  }

  String? _mapTypeToCategory(String type) {
    if (type == 'crypto') return 'Crypto';
    if (type == 'stock') return 'Stocks';
    if (type == 'metal') return 'Metals';
    if (type == 'etf') return 'ETF';
    if (type == 'bond') return 'Bonds';
    if (type == 'commodity') return 'Commodities';
    if (type == 'forex') return 'Forex';
    if (type == 'index') return 'Indices';
    if (type == 'mutualfund') return 'Mutual Funds';
    return null;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _fetchHistoricalPrice() async {
    if (!mounted || _selectedSymbol.isEmpty) return;
    final cacheKey =
        '${_selectedSymbol}_${_selectedType}_${DateFormat('yyyyMMdd').format(_selectedDate)}';
    final rate = Provider.of<CurrencyProvider>(
      context,
      listen: false,
    ).exchangeRate;

    if (_priceCache.containsKey(cacheKey)) {
      _priceController.text = (_priceCache[cacheKey]! * rate).toStringAsFixed(
        2,
      );
      return;
    }
    setState(() => _isLoadingPrice = true);
    try {
      double? price = await _portfolioService.getHistoricalPrice(
        _selectedSymbol,
        _selectedType,
        _selectedDate,
      );
      price ??= 100.0;
      if (mounted) {
        _priceCache[cacheKey] = price;
        _priceController.text = (price * rate).toStringAsFixed(2);
      }
    } finally {
      if (mounted) setState(() => _isLoadingPrice = false);
    }
  }

  // Widoczność kalendarza
  Future<void> _selectDate() async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    final themeData = Theme.of(context);

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2021), // Blokada przed 2021 rokiem z powodu błędu api
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: themeData.copyWith(
            datePickerTheme: DatePickerThemeData(
              backgroundColor: themeData.colorScheme.surface, // Kontrastowe tło
              headerBackgroundColor: themeData.colorScheme.primary,
              headerForegroundColor: themeData.colorScheme.onPrimary,
              dayStyle: TextStyle(color: themeData.colorScheme.onSurface),
            ),
            colorScheme: themeData.colorScheme.copyWith(
              onSurface: themeData.colorScheme.onSurface, // Kolor tekstu dni
            ),
          ),
          child: child!,
        );
      },
      helpText: t.selectPurchaseDate,
      cancelText: t.cancel,
      confirmText: t.confirm,
    );

    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
      if (_selectedSymbol.isNotEmpty) {
        _debounceTimer = Timer(
          const Duration(milliseconds: 600),
          _fetchHistoricalPrice,
        );
      }
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final rate = Provider.of<CurrencyProvider>(
        context,
        listen: false,
      ).exchangeRate;
      final asset = PortfolioAsset(
        id: widget.existingAsset?.id ?? const Uuid().v4(),
        assetName: _selectedAsset,
        assetSymbol: _selectedSymbol,
        assetType: _selectedType,
        purchaseDate: _selectedDate,
        purchasePrice: double.parse(_priceController.text) / rate,
        quantity: double.parse(_quantityController.text),
        imageUrl: _selectedImageUrl,
      );
      Navigator.of(context).pop(asset);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencySymbol = Provider.of<CurrencyProvider>(
      context,
    ).currencySymbol;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.existingAsset != null ? t.editAsset : t.addAsset,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            AddAssetForm(
              t: t,
              currencySymbol: currencySymbol,
              formKey: _formKey,
              quantityController: _quantityController,
              priceController: _priceController,
              isLoadingPrice: _isLoadingPrice,
              isEditing: widget.existingAsset != null,
              selectedCategory: _selectedCategory,
              selectedAsset: _selectedAsset,
              selectedType: _selectedType,
              selectedDate: _selectedDate,
              assetsByCategory: AssetConstants.assetsByCategory,
              onCategoryChanged: (val) {
                if (val != _selectedCategory) {
                  setState(() {
                    _selectedCategory = val;
                    _selectedAsset = '';
                    _selectedSymbol = '';
                    _selectedType = '';
                    _selectedImageUrl = '';
                    _priceController.clear();
                  });
                }
              },
              onAssetChanged: (val) {
                if (val != null) {
                  final asset = AssetConstants
                      .assetsByCategory[_selectedCategory]!
                      .firstWhere((a) => a['name'] == val);
                  setState(() {
                    _selectedAsset = val;
                    _selectedSymbol = asset['symbol']!;
                    _selectedType = asset['type']!;
                    _selectedImageUrl = asset['image'] ?? '';
                  });
                  _fetchHistoricalPrice();
                }
              },
              onDateTap: _selectDate,
              onSubmit: _submit,
              onCancel: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
