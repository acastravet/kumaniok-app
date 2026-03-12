import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../listings/domain/entities/listing.dart';
import '../../../listings/domain/repositories/listing_repository.dart';
import '../../../listings/presentation/providers/listing_providers.dart';
import '../../../listings/presentation/widgets/listing_card.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  List<Listing> _nearbyListings = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadNearby();
  }

  Future<void> _loadNearby() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // Default: London as fallback if location not available
      const lat = 51.5074;
      const lng = -0.1278;
      final repo = ref.read(listingRepositoryProvider);
      final list = await repo.findNearby(
        latitude: lat,
        longitude: lng,
        radiusKm: 10,
        limit: 50,
      );
      setState(() {
        _nearbyListings = list;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Near you'),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _loadNearby,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error!),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _loadNearby,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _nearbyListings.isEmpty
                  ? const Center(child: Text('No listings nearby'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _nearbyListings.length,
                      itemBuilder: (context, index) {
                        final listing = _nearbyListings[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ListingCard(
                            listing: listing,
                            onTap: () =>
                                context.push('/listing/${listing.id}'),
                          ),
                        );
                      },
                    ),
    );
  }
}
