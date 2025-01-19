class TransactionsLimits {
  final double? dailyAmountLimit;
  final double? nightlyAmountLimit;
  final double? selfDailyAmountLimit;
  final double? selfNightlyAmountLimit;

  TransactionsLimits({
    this.dailyAmountLimit,
    this.nightlyAmountLimit,
    this.selfDailyAmountLimit,
    this.selfNightlyAmountLimit,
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
      nightlyAmountLimit: parseDouble(json['nightly_amount_limit']),
      selfDailyAmountLimit: parseDouble(json['self_daily_amount_limit']),
      selfNightlyAmountLimit: parseDouble(json['self_nightly_amount_limit']),
    );
  }
}
