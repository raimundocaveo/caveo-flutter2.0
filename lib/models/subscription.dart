class Subscription {
  bool isSubscriptionActive;

  Subscription.fromMap(Map<String, dynamic> map) : isSubscriptionActive = map['isSubscriptionActive'];
}
