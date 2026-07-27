import 'package:supabase_flutter/supabase_flutter.dart';

class SavedItemsService {
  final _supabase = Supabase.instance.client;

  /// Get the current user's ID, or null if not logged in.
  String? get _userId => _supabase.auth.currentUser?.id;

  /// Save a listing to the user's saved items.
  Future<void> saveItem(String listingId) async {
    final userId = _userId;
    if (userId == null) throw Exception('Not logged in');

    try {
      await _supabase.from('saved_items').insert({
        'user_id': userId,
        'listing_id': listingId,
      });
    } catch (e) {
      // Ignore duplicate saves (unique constraint violation)
      if (e.toString().contains('duplicate') || e.toString().contains('23505')) {
        return;
      }
      throw Exception('Failed to save item: $e');
    }
  }

  /// Remove a listing from the user's saved items.
  Future<void> unsaveItem(String listingId) async {
    final userId = _userId;
    if (userId == null) throw Exception('Not logged in');

    try {
      await _supabase
          .from('saved_items')
          .delete()
          .eq('user_id', userId)
          .eq('listing_id', listingId);
    } catch (e) {
      throw Exception('Failed to unsave item: $e');
    }
  }

  /// Toggle save state — saves if not saved, unsaves if already saved.
  /// Returns true if the item is now saved, false if unsaved.
  Future<bool> toggleSave(String listingId) async {
    final saved = await isSaved(listingId);
    if (saved) {
      await unsaveItem(listingId);
      return false;
    } else {
      await saveItem(listingId);
      return true;
    }
  }

  /// Check if a listing is saved by the current user.
  Future<bool> isSaved(String listingId) async {
    final userId = _userId;
    if (userId == null) return false;

    try {
      final data = await _supabase
          .from('saved_items')
          .select('id')
          .eq('user_id', userId)
          .eq('listing_id', listingId)
          .maybeSingle();

      return data != null;
    } catch (e) {
      return false;
    }
  }

  /// Fetch all saved listing IDs for the current user.
  Future<Set<String>> fetchSavedListingIds() async {
    final userId = _userId;
    if (userId == null) return {};

    try {
      final List<dynamic> data = await _supabase
          .from('saved_items')
          .select('listing_id')
          .eq('user_id', userId);

      return data.map((row) => row['listing_id'] as String).toSet();
    } catch (e) {
      return {};
    }
  }

  /// Fetch full listing details for all saved items.
  Future<List<Map<String, dynamic>>> fetchSavedListings() async {
    final userId = _userId;
    if (userId == null) return [];

    try {
      final List<dynamic> data = await _supabase
          .from('saved_items')
          .select('listing_id, listings(*)')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      // Extract the nested listing data
      return data
          .where((row) => row['listings'] != null)
          .map((row) => Map<String, dynamic>.from(row['listings'] as Map))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch saved listings: $e');
    }
  }
}
