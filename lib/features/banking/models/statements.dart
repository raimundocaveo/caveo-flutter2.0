import 'package:flutter/material.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';

enum StatementType {
  taxPayment,
  transferReceived,
  transferSent,
}

extension StatementTypeExtension on StatementType {
  String get value {
    switch (this) {
      case StatementType.taxPayment:
        return 'tax-payment';
      case StatementType.transferReceived:
        return 'transfer-received';
      case StatementType.transferSent:
        return 'transfer-sent';
    }
  }

  static StatementType fromString(String type) {
    switch (type) {
      case 'tax-payment':
        return StatementType.taxPayment;
      case 'transfer-received':
        return StatementType.transferReceived;
      case 'transfer-sent':
        return StatementType.transferSent;
      default:
        throw ArgumentError('Unknown StatementType: $type');
    }
  }

  Color get iconColor {
    switch (this) {
      case StatementType.transferReceived:
        return AppColors.green;
      case StatementType.transferSent:
        return AppColors.red;
      case StatementType.taxPayment:
      default:
        return AppColors.baseGrey;
    }
  }

  String get icon {
    switch (this) {
      case StatementType.transferReceived:
        return Constants.icTransfer;
      case StatementType.transferSent:
        return Constants.icTransfer;
      case StatementType.taxPayment:
      default:
        return Constants.icCoin;
    }
  }
}

class Statement {
  final String id;
  final DateTime createdAt;
  final DateTime confirmedAt;
  final num value;
  final StatementType type;
  final String description;
  final Color color;
  final String icon;
  final String recepient;

  Statement({
    required this.id,
    required this.createdAt,
    required this.confirmedAt,
    required this.value,
    required this.type,
    required this.description,
    required this.recepient,
  })  : color = type.iconColor,
        icon = type.icon;

  factory Statement.fromMap(Map<String, dynamic> map) {
    return Statement(
      id: map['id'],
      createdAt: DateTime.parse(map['createdAt']),
      confirmedAt: DateTime.parse(map['confirmedAt']),
      value: map['value'],
      type: StatementTypeExtension.fromString(map['type']),
      description: map['description'],
      recepient: map['recepient'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'confirmedAt': confirmedAt.toIso8601String(),
      'value': value,
      'type': type.value,
      'description': description,
      'recepient': recepient,
    };
  }
}
