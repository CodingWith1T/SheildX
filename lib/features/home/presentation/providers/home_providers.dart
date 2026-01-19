import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../search/data/models/search_result_model.dart';
import '../../../search/data/services/search_service.dart';

final selectedCategoryProvider = StateProvider<String>((ref) => 'Milf');
final currentTabProvider = StateProvider<int>((ref) => 0);

final homeVideosProvider = FutureProvider<List<SearchResultModel>>((ref) async {
  final category = ref.watch(selectedCategoryProvider);
  final searchService = ref.watch(searchServiceProvider);
  
  // Clean up category name for search (lowercase, maybe add "sex" suffix if needed for better results, but let's stick to name for now)
  return await searchService.search(category);
});
