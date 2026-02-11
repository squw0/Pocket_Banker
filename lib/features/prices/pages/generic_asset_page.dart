import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pocket_banker/models/asset_model.dart';
import 'package:pocket_banker/features/prices/widgets/custom_asset_tile.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

abstract class AssetService {
  Future<List<Asset>> getAssets();
}

class GenericAssetPage extends StatefulWidget {
  final Future<List<Asset>> Function() fetchFunction;
  final String assetType;

  const GenericAssetPage({
    super.key,
    required this.fetchFunction,
    required this.assetType,
  });

  @override
  State<GenericAssetPage> createState() => _GenericAssetPageState();
}

class _GenericAssetPageState extends State<GenericAssetPage>
    with AutomaticKeepAliveClientMixin {
  List<Asset> _assets = [];
  bool _isLoading = true;
  String? _error;
  Timer? _timer;

  @override
  bool get wantKeepAlive => true; // Zapobiega przeładowaniu przy zmianie tabów

  @override
  void initState() {
    super.initState();
    _loadAssets();
    // Odświeżanie co 60 sekund
    _timer = Timer.periodic(
      const Duration(seconds: 60),
      (_) => _refreshInBackground(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadAssets() async {
    if (!mounted) return;
    setState(() {
      if (_assets.isEmpty) {
        _isLoading = true;
      }
      _error = null;
    });

    try {
      final assets = await widget.fetchFunction();
      if (mounted) {
        setState(() {
          _assets = assets;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _refreshInBackground() async {
    try {
      final assets = await widget.fetchFunction();
      if (mounted) {
        setState(() => _assets = assets);
      }
    } catch (e) {
      debugPrint('Background refresh error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final t = Provider.of<LanguageProvider>(context).translations;

    if (_isLoading && _assets.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    if (_error != null && _assets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            SizedBox(height: 16),
            Text(
              t.errorLoadingData,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            ElevatedButton(onPressed: _loadAssets, child: Text(t.retry)),
          ],
        ),
      );
    }

    if (_assets.isEmpty) {
      return Center(child: Text(t.noData));
    }

    return RefreshIndicator(
      onRefresh: _loadAssets,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _assets.length,
        itemBuilder: (context, index) {
          return AssetTile(asset: _assets[index], assetType: widget.assetType);
        },
      ),
    );
  }
}
