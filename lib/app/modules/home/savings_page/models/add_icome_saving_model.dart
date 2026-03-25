// class TransactionModel {
//   final String id;
//   final String title;
//   final double amount;
//   final String category;
//   final String date;
//   final String paymentType;
//
//   TransactionModel({
//     required this.id,
//     required this.title,
//     required this.amount,
//     required this.category,
//     required this.date,
//     required this.paymentType
//   });
//
//   Map<String, dynamic> toJson() {
//     return {
//       "id": id,
//       "title": title,
//       "amount": amount,
//       "category": category,
//       "date": date,
//       "paymentType":paymentType,
//     };
//   }
//
//   factory TransactionModel.fromJson(Map<String, dynamic> json) {
//     return IncomeModel(
//       id: json["id"] ?? "",
//       title: json["title"] ?? "",
//       amount: (json["amount"] ?? 0).toDouble(),
//       category: json["category"] ?? "",
//       date: json["date"] ?? "",
//       paymentType: json['paymentType'] ?? 'offline',
//     );
//   }
// }
