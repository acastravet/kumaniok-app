import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/providers/auth_notifier.dart';
import '../../data/datasources/listing_remote_data_source.dart';
import '../../data/repositories/listing_repository_impl.dart';
import '../../domain/entities/listing.dart';
import '../../domain/repositories/listing_repository.dart';

final listingRepositoryProvider = Provider<ListingRepository>((ref) {
  final dio = ref.watch(dioClientProvider);
  final ds = ListingRemoteDataSource(dio: dio);
  return ListingRepositoryImpl(remote: ds);
});

final listingDetailProvider =
    FutureProvider.family<Listing?, String>((ref, id) async {
  final repo = ref.watch(listingRepositoryProvider);
  try {
    return await repo.getListingById(id);
  } catch (_) {
    return null;
  }
});
