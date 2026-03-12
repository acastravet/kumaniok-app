import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/listing.dart';
import '../providers/listing_providers.dart';

class ListingDetailScreen extends ConsumerWidget {
  const ListingDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncListing = ref.watch(listingDetailProvider(id));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listing'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),
      body: asyncListing.when(
        data: (listing) {
          if (listing == null) {
            return const Center(child: Text('Not found'));
          }
          return _ListingDetailBody(listing: listing);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _ListingDetailBody extends StatelessWidget {
  const _ListingDetailBody({required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (listing.imageUrl != null && listing.imageUrl!.isNotEmpty)
            AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                listing.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              ),
            )
          else
            AspectRatio(
              aspectRatio: 1,
              child: ColoredBox(
                color: Colors.grey.shade300,
                child: Icon(Icons.inventory_2_outlined,
                    size: 64, color: Colors.grey.shade600),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (listing.price != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    '€${listing.price!.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
                const SizedBox(height: 16),
                Text(
                  listing.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (listing.categoryName != null) ...[
                  const SizedBox(height: 16),
                  Chip(label: Text(listing.categoryName!)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
