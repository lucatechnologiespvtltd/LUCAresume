import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionModel {
  final String plan;
  final DateTime? expiryDate;
  final bool isPremium;

  const SubscriptionModel({
    required this.plan,
    required this.expiryDate,
    required this.isPremium,
  });

  factory SubscriptionModel.free() {
    return const SubscriptionModel(
      plan: 'free',
      expiryDate: null,
      isPremium: false,
    );
  }

  factory SubscriptionModel.fromMap(Map<String, dynamic> map) {
    final expiry = map['expiryDate'];
    return SubscriptionModel(
      plan: map['plan'] as String? ?? 'free',
      expiryDate: expiry is Timestamp ? expiry.toDate() : null,
      isPremium: map['isPremium'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'plan': plan,
        'expiryDate': expiryDate == null ? null : Timestamp.fromDate(expiryDate!),
        'isPremium': isPremium,
      };
}
