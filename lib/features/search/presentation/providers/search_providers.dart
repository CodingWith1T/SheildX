import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/search_service.dart';
import '../../data/models/search_result_model.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<SearchResultModel>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return [];
  
  final service = ref.watch(searchServiceProvider);
  return await service.search(query);
});
