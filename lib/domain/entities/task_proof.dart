class TaskProof {
  final String id;
  final String taskId;
  final String? photoPath;
  final double? latitude;
  final double? longitude;
  final DateTime timestamp;
  final String? comment;
  final ProofType type;

  TaskProof({
    required this.id,
    required this.taskId,
    this.photoPath,
    this.latitude,
    this.longitude,
    required this.timestamp,
    this.comment,
    required this.type,
  });

  TaskProof copyWith({
    String? id,
    String? taskId,
    String? photoPath,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
    String? comment,
    ProofType? type,
  }) {
    return TaskProof(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      photoPath: photoPath ?? this.photoPath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
      comment: comment ?? this.comment,
      type: type ?? this.type,
    );
  }
}

enum ProofType {
  arrival,
  completion,
}

