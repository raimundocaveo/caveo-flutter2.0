class TransactionsLimits {
  final double? dailyAmountLimit;
  final double? dailyAmountPercentage;
  final double? dailyAmountUsed;
  final double? nightlyAmountLimit;
  final double? nightlyAmountPercentage;
  final double? nightlyAmountUsed;
  final double? selfDailyAmountLimit;
  final double? selfDailyAmountPercentage;
  final double? selfDailyAmountUsed;
  final double? selfNightlyAmountLimit;
  final double? selfNightlyAmountPercentage;
  final double? selfNightlyAmountUsed;

  TransactionsLimits({
    this.dailyAmountLimit,
    this.dailyAmountPercentage,
    this.dailyAmountUsed,
    this.nightlyAmountLimit,
    this.nightlyAmountPercentage,
    this.nightlyAmountUsed,
    this.selfDailyAmountLimit,
    this.selfDailyAmountPercentage,
    this.selfDailyAmountUsed,
    this.selfNightlyAmountLimit,
    this.selfNightlyAmountPercentage,
    this.selfNightlyAmountUsed,
  });

  factory TransactionsLimits.fromJson(Map<String, dynamic> json) {
    double? parseDouble(dynamic value) {
      if (value == null) return null;
      if (value is String) return double.tryParse(value);
      if (value is num) return value.toDouble();
      return null;
    }

    return TransactionsLimits(
      dailyAmountLimit: parseDouble(json['daily_amount_limit']),
      dailyAmountPercentage: parseDouble(json['daily_amount_percentage']),
      dailyAmountUsed: parseDouble(json['daily_amount_used']),
      nightlyAmountLimit: parseDouble(json['nightly_amount_limit']),
      nightlyAmountPercentage: parseDouble(json['nightly_amount_percentage']),
      nightlyAmountUsed: parseDouble(json['nightly_amount_used']),
      selfDailyAmountLimit: parseDouble(json['self_daily_amount_limit']),
      selfDailyAmountPercentage: parseDouble(json['self_daily_amount_percentage']),
      selfDailyAmountUsed: parseDouble(json['self_daily_amount_used']),
      selfNightlyAmountLimit: parseDouble(json['self_nightly_amount_limit']),
      selfNightlyAmountPercentage: parseDouble(json['self_nightly_amount_percentage']),
      selfNightlyAmountUsed: parseDouble(json['self_nightly_amount_used']),
    );
  }
}
