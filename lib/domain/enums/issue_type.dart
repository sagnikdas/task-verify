enum IssueType {
  electrical,
  plumbing,
  housekeeping,
  maintenance,
  other,
}

extension IssueTypeExtension on IssueType {
  String get displayName {
    switch (this) {
      case IssueType.electrical:
        return 'Electrical';
      case IssueType.plumbing:
        return 'Plumbing';
      case IssueType.housekeeping:
        return 'Housekeeping';
      case IssueType.maintenance:
        return 'Maintenance';
      case IssueType.other:
        return 'Other';
    }
  }
}

