import 'task_status.dart';
import 'issue_type.dart';
import 'priority.dart';
import 'task_proof.dart';

class Task {
  final String id;
  final String flatNumber;
  final IssueType issueType;
  final Priority priority;
  final TaskStatus status;
  final String assignedStaffId;
  final String? assignedStaffName;
  final String? managerId;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime? closedAt;
  final List<TaskProof> proofs;
  final String? otp;
  final String? description;

  Task({
    required this.id,
    required this.flatNumber,
    required this.issueType,
    required this.priority,
    required this.status,
    required this.assignedStaffId,
    this.assignedStaffName,
    this.managerId,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.closedAt,
    this.proofs = const [],
    this.otp,
    this.description,
  });

  Task copyWith({
    String? id,
    String? flatNumber,
    IssueType? issueType,
    Priority? priority,
    TaskStatus? status,
    String? assignedStaffId,
    String? assignedStaffName,
    String? managerId,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? closedAt,
    List<TaskProof>? proofs,
    String? otp,
    String? description,
  }) {
    return Task(
      id: id ?? this.id,
      flatNumber: flatNumber ?? this.flatNumber,
      issueType: issueType ?? this.issueType,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      assignedStaffId: assignedStaffId ?? this.assignedStaffId,
      assignedStaffName: assignedStaffName ?? this.assignedStaffName,
      managerId: managerId ?? this.managerId,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      closedAt: closedAt ?? this.closedAt,
      proofs: proofs ?? this.proofs,
      otp: otp ?? this.otp,
      description: description ?? this.description,
    );
  }

  TaskProof? get arrivalProof {
    final arrivalProofs = proofs.where((p) => p.type == ProofType.arrival);
    return arrivalProofs.isEmpty ? null : arrivalProofs.first;
  }

  List<TaskProof> get completionProofs {
    return proofs.where((p) => p.type == ProofType.completion).toList();
  }
}

