import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sheildx/core/api/dio_client.dart';
import 'package:sheildx/core/api/api_endpoints.dart';
import 'package:sheildx/core/errors/failures.dart';
import 'package:sheildx/features/reports/data/models/report_model.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ReportRepository(dio);
});

class ReportRepository {
  final Dio _dio;

  ReportRepository(this._dio);

  Future<Either<Failure, List<ReportModel>>> getReports(String username, String verifyId) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.getCaseResults,
        data: {
          'username': username,
          'verifyId': verifyId,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'] ?? [];
        return Right(data.map((e) => ReportModel.fromJson(e)).toList());
      } else {
        return Left(ServerFailure('Server Error: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown Error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
