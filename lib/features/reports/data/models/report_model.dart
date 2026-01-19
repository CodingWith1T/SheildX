import 'package:equatable/equatable.dart';

class ReportModel extends Equatable {
  final String id;
  final String title;
  final String status;
  final String? result;

  const ReportModel({
    required this.id,
    required this.title,
    required this.status,
    this.result,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      status: json['status'] ?? '',
      result: json['result'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'status': status,
      'result': result,
    };
  }

  @override
  List<Object?> get props => [id, title, status, result];
}
