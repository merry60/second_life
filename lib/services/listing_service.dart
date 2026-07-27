import 'package:supabase_flutter/supabase_flutter.dart';

class ListingService {
  final _supabase = Supabase.instance.client;

  /// Fetches active listings from Supabase.
  /// If [category] is null or 'All', returns all active listings.
  /// Otherwise, filters by the given category (e.g. 'Shoes', 'Tops').
  Future<List<Map<String, dynamic>>> fetchListings({String? category}) async {
    try {
      var query = _supabase
          .from('listings')
          .select()
          .eq('status', 'Active');

      if (category != null && category != 'All') {
        query = query.eq('category', category);
      }

      final List<dynamic> data = await query.order('created_at', ascending: false);

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      throw Exception('Failed to fetch listings: $e');
    }
  }
}
