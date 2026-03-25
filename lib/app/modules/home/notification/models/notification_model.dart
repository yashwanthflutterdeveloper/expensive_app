class NotificationModel {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime dateTime;
  final bool isIncome;
  final String process;

  NotificationModel({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.dateTime,
    required this.isIncome,
    required this.process,
  });

  // Convert to Map for Firebase
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'process': process,
      'title': title,
      'category': category,
      'amount': amount,
      'dateTime': dateTime.toIso8601String(),
      'isIncome': isIncome,
    };
  }

  // Safe conversion back from Firebase
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id']?.toString() ?? '',                       // avoid null crash
      process: json['process']?.toString() ?? 'unknown',      // default fallback
      title: json['title']?.toString() ?? 'No Title',
      category: json['category']?.toString() ?? 'General',
      amount: (json['amount'] != null)
          ? (json['amount'] as num).toDouble()
          : 0.0,                                              // safe parsing
      dateTime: (json['dateTime'] != null && json['dateTime'].toString().isNotEmpty)
          ? DateTime.tryParse(json['dateTime'].toString()) ?? DateTime.now()
          : DateTime.now(),
      isIncome: json['isIncome'] ?? false,                    // default to false
    );
  }
}
