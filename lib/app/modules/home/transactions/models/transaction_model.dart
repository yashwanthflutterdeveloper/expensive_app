// class TransactionModel {
//   final String id;
//   final String title;
//   final String category;
//   final double amount;
//   final DateTime dateTime;
//   final bool isIncome; // true for income, false for expense
//   final String? paymentType;
//
//   TransactionModel({
//     required this.id,
//     required this.title,
//     required this.category,
//     required this.amount,
//     required this.dateTime,
//     required this.isIncome,
//     required this.paymentType
//   });
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "category": category,
//     "amount": amount,
//     "dateTime": dateTime.toIso8601String(),
//     "isIncome": isIncome,
//   };
//
//   factory TransactionModel.fromJson(Map<String, dynamic> json) => TransactionModel(
//     id: json["id"],
//     title: json["title"],
//     category: json["category"],
//     amount: (json["amount"] ?? 0).toDouble(),
//     dateTime: DateTime.parse(json["dateTime"]),
//     isIncome: json["isIncome"] ?? true,
//     paymentType: json["paymentType"] ?? true,
//   );
// }
//
// /// Internal helper class to combine income & expense
// class TransactionItem {
//   final String title;
//   final String category;
//   final double amount;
//   final DateTime dateTime;
//   final bool isIncome;
//
//   TransactionItem({
//     required this.title,
//     required this.category,
//     required this.amount,
//     required this.dateTime,
//     required this.isIncome,
//   });
// }
