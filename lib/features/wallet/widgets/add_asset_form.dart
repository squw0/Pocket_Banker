import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'dart:math';

class AddAssetForm extends StatelessWidget {
  final dynamic t;
  final String currencySymbol;
  final GlobalKey<FormState> formKey;
  final TextEditingController quantityController;
  final TextEditingController priceController;
  final bool isLoadingPrice;
  final bool isEditing;

  final String? selectedCategory;
  final String selectedAsset;
  final String selectedType;
  final DateTime selectedDate;

  final Map<String, List<Map<String, String>>> assetsByCategory;

  final Function(String?) onCategoryChanged;
  final Function(String?) onAssetChanged;
  final VoidCallback onDateTap;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;

  const AddAssetForm({
    super.key,
    required this.t,
    required this.currencySymbol,
    required this.formKey,
    required this.quantityController,
    required this.priceController,
    required this.isLoadingPrice,
    required this.isEditing,
    required this.selectedCategory,
    required this.selectedAsset,
    required this.selectedType,
    required this.selectedDate,
    required this.assetsByCategory,
    required this.onCategoryChanged,
    required this.onAssetChanged,
    required this.onDateTap,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDropdownLabel(context, t.selectCategory),
            _buildDropdownContainer(
              context,
              DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: selectedCategory,
                  hint: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(t.selectCategory),
                  ),
                  dropdownColor: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  onChanged: isEditing ? null : onCategoryChanged,
                  disabledHint: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      selectedCategory != null
                          ? _translateCategory(selectedCategory!, t)
                          : '',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  items: assetsByCategory.keys.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(_translateCategory(category, t)),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (selectedCategory != null) ...[
              _buildDropdownLabel(context, t.selectAsset),
              _buildDropdownContainer(
                context,
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selectedAsset.isEmpty ? null : selectedAsset,
                    hint: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(t.selectAsset),
                    ),
                    dropdownColor: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    menuMaxHeight: 300,
                    onChanged: isEditing ? null : onAssetChanged,
                    disabledHint: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        selectedAsset,
                        style: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    items: assetsByCategory[selectedCategory]!.map((asset) {
                      return DropdownMenuItem<String>(
                        value: asset['name'],
                        child: Row(
                          children: [
                            // wygląd ikony
                            const SizedBox(width: 8),
                            _buildItemIcon(context, asset),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    asset['name']!,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                  Text(
                                    asset['symbol']!,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            if (selectedAsset.isNotEmpty) ...[
              _buildLabel(context, t.purchaseDate),
              InkWell(
                onTap: onDateTap,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withValues(alpha: 0.5),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat('dd/MM/yyyy').format(selectedDate),
                        style: const TextStyle(fontSize: 16),
                      ),
                      Icon(
                        Icons.calendar_today,
                        size: 20,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildLabel(context, '${t.purchasePrice} ($currencySymbol)'),
              TextFormField(
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _buildInputDecoration(
                  context,
                  hint: isLoadingPrice ? t.loadingPrice : '0.00',
                  prefix: '$currencySymbol ',
                  suffix: isLoadingPrice
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? t.pleaseEnterPrice : null,
              ),
              const SizedBox(height: 16),
              _buildLabel(context, t.quantity),
              TextFormField(
                controller: quantityController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _buildInputDecoration(
                  context,
                  hint: '0.00',
                  suffixText: selectedType == 'metal' ? ' g' : null,
                ),
                validator: (value) => value == null || value.isEmpty
                    ? t.pleaseEnterQuantity
                    : null,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: onCancel, child: Text(t.cancel)),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: isLoadingPrice ? null : onSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: Text(t.save),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // formularz stylizacja
  Widget _buildDropdownContainer(BuildContext context, Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
        ),
      ),
      child: child,
    );
  }

  Widget _buildLabel(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 4),
    child: Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
      ),
    ),
  );
  Widget _buildDropdownLabel(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 4),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
    ),
  );

  InputDecoration _buildInputDecoration(
    BuildContext context, {
    String? hint,
    String? prefix,
    Widget? suffix,
    String? suffixText,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixText: prefix,
      suffixIcon: suffix,
      suffixText: suffixText,
      filled: true,
      fillColor: Theme.of(
        context,
      ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary,
          width: 2,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget _buildItemIcon(BuildContext context, Map<String, String> asset) {
    if (asset['image'] != null && asset['image']!.isNotEmpty) {
      return CircleAvatar(
        radius: 14,
        backgroundColor: Colors.transparent,
        backgroundImage: CachedNetworkImageProvider(asset['image']!),
      );
    }
    return CircleAvatar(
      radius: 14,
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      child: Text(
        asset['symbol']!.substring(0, min(2, asset['symbol']!.length)),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  String _translateCategory(String category, dynamic t) {
    if (category == 'Crypto') return t.catCrypto;
    if (category == 'Stocks') return t.catStocks;
    if (category == 'Metals') return t.catMetals;
    if (category == 'ETF') return t.catEtf;
    if (category == 'Bonds') return t.catBonds;
    if (category == 'Commodities') return t.catCommodities;
    if (category == 'Forex') return t.catForex;
    if (category == 'Indices') return t.catIndices;
    if (category == 'Mutual Funds') return t.catMutualFunds;
    return category;
  }
}
