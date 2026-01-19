import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sheildx/features/reports/data/models/report_model.dart';
import 'package:sheildx/features/reports/data/repositories/report_repository.dart';

part 'report_provider.g.dart';

@riverpod
class ReportNotifier extends _$ReportNotifier {
  @override
  FutureOr<List<ReportModel>> build() async {
    return [];
  }

  Future<void> fetchReports(String username, String verifyId) async {
    state = const AsyncValue.loading();
    final repository = ref.read(reportRepositoryProvider);
    final result = await repository.getReports(username, verifyId);
    
    result.fold(
      (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
      (reports) => state = AsyncValue.data(reports),
    );
  }
}
