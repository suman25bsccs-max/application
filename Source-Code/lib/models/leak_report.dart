enum LeakSeverity {
  low('Low'),
  medium('Medium'),
  high('High');

  const LeakSeverity(this.label);
  final String label;

  static LeakSeverity fromName(String? value) {
    return LeakSeverity.values.firstWhere(
      (item) => item.name == value,
      orElse: () => LeakSeverity.medium,
    );
  }
}

enum LeakStatus {
  open('Open'),
  inProgress('In Progress'),
  resolved('Resolved');

  const LeakStatus(this.label);
  final String label;

  static LeakStatus fromName(String? value) {
    return LeakStatus.values.firstWhere(
      (item) => item.name == value,
      orElse: () => LeakStatus.open,
    );
  }
}

class LeakReport {
  const LeakReport({
    required this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.severity,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String location;
  final String description;
  final LeakSeverity severity;
  final LeakStatus status;
  final DateTime createdAt;

  LeakReport copyWith({
    String? id,
    String? title,
    String? location,
    String? description,
    LeakSeverity? severity,
    LeakStatus? status,
    DateTime? createdAt,
  }) {
    return LeakReport(
      id: id ?? this.id,
      title: title ?? this.title,
      location: location ?? this.location,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'location': location,
        'description': description,
        'severity': severity.name,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory LeakReport.fromJson(Map<String, dynamic> json) {
    return LeakReport(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled leak',
      location: json['location'] as String? ?? 'Unknown location',
      description: json['description'] as String? ?? '',
      severity: LeakSeverity.fromName(json['severity'] as String?),
      status: LeakStatus.fromName(json['status'] as String?),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
