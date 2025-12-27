enum TaskStatus {
  created,
  assigned,
  inProgress,
  completedPendingOtp,
  closed,
  reopened,
}

extension TaskStatusExtension on TaskStatus {
  String get displayName {
    switch (this) {
      case TaskStatus.created:
        return 'Created';
      case TaskStatus.assigned:
        return 'Assigned';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completedPendingOtp:
        return 'Completed (OTP Pending)';
      case TaskStatus.closed:
        return 'Closed';
      case TaskStatus.reopened:
        return 'Reopened';
    }
  }

  bool get isOtpPending => this == TaskStatus.completedPendingOtp;
  bool get canStart => this == TaskStatus.assigned;
  bool get canComplete => this == TaskStatus.inProgress;
  bool get canClose => this == TaskStatus.completedPendingOtp;
}

