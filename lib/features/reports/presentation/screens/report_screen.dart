import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sheildx/shared/widgets/app_button.dart';
import 'package:sheildx/features/reports/presentation/providers/report_provider.dart';

class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key});

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  final _usernameController = TextEditingController();
  final _verifyIdController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _verifyIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reportState = ref.watch(reportNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('API Implementation Demo'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _verifyIdController,
              decoration: const InputDecoration(
                labelText: 'Verify ID',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            AppButton(
              text: 'Fetch Reports',
              isLoading: reportState.isLoading,
              onPressed: () {
                ref.read(reportNotifierProvider.notifier).fetchReports(
                      _usernameController.text,
                      _verifyIdController.text,
                    );
              },
            ),
            const SizedBox(height: 24),
            Expanded(
              child: reportState.when(
                data: (reports) {
                  if (reports.isEmpty) {
                    return const Center(child: Text('No reports found.'));
                  }
                  return ListView.builder(
                    itemCount: reports.length,
                    itemBuilder: (context, index) {
                      final report = reports[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Text(report.title),
                          subtitle: Text('Status: ${report.status}'),
                          trailing: const Icon(Icons.chevron_right),
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Text(
                    'Error: $error',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
