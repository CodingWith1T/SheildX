import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/search_result_model.dart';

final searchServiceProvider = Provider((ref) => SearchService(Dio()));

class SearchService {
  final Dio _dio;

  SearchService(this._dio) {
    _dio.options.baseUrl = ApiEndpoints.rapidApiBaseUrl;
    _dio.options.headers = {
      'x-rapidapi-key': ApiEndpoints.rapidApiKey,
      'x-rapidapi-host': ApiEndpoints.rapidApiHost,
      'Content-Type': 'application/json',
    };
  }

  Future<List<SearchResultModel>> search(String query) async {
    try {
      print('🔍 Searching for: $query');
      
      final response = await _dio.post(
        ApiEndpoints.searchEndpoint,
        data: {'q': query},
      );
      
      print('📡 Response Status: ${response.statusCode}');
      print('📦 Response Data Type: ${response.data.runtimeType}');
      print('📦 Response Data: ${response.data}');
      
      // Parse the response data - API returns a List
      if (response.data is List) {
        List<SearchResultModel> results = [];
        for (var item in response.data) {
          if (item is Map<String, dynamic>) {
            results.add(SearchResultModel.fromJson(item));
          }
        }
        print('✅ Parsed ${results.length} results');
        return results;
      }
      
      // Fallback for Map response (if API changes)
      if (response.data is Map<String, dynamic>) {
        List<SearchResultModel> results = [];
        response.data.forEach((key, value) {
          print('🔑 Key: $key, Value Type: ${value.runtimeType}');
          if (value is Map<String, dynamic>) {
            results.add(SearchResultModel.fromJson(value));
          }
        });
        print('✅ Parsed ${results.length} results');
        return results;
      }
      
      print('⚠️ Response data is neither List nor Map, returning empty list');
      return [];
    } on DioException catch (e) {
      print('❌ DioException: ${e.message}');
      print('❌ Response: ${e.response?.data}');
      throw Exception('Failed to perform search: ${e.message}');
    } catch (e) {
      print('❌ Unexpected error: $e');
      rethrow;
    }
  }
}
