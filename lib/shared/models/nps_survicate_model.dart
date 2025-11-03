class NpsSurvicateModel {
  final int? id;
  final int? userId;
  final String? event;
  final String? sendAt;
  final int? value;
  final String? comment;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool hasAnswered;
  final bool hasViewed;

  const NpsSurvicateModel({
    this.id,
    this.userId,
    this.event,
    this.sendAt,
    this.value,
    this.comment,
    this.createdAt,
    this.updatedAt,
    required this.hasAnswered,
    required this.hasViewed,
  });

  /// Verifica se deve mostrar a pesquisa
  /// Retorna true apenas se:
  /// - Tem um ID válido
  /// - Ainda não foi respondida
  /// - Ainda não foi visualizada
  bool get shouldShowSurvey {
    return id != null && !hasAnswered && !hasViewed;
  }

  /// Verifica se é uma resposta vazia (todos os campos null)
  bool get isEmpty {
    return id == null &&
        userId == null &&
        event == null &&
        sendAt == null &&
        value == null &&
        comment == null &&
        createdAt == null &&
        updatedAt == null;
  }

  factory NpsSurvicateModel.fromJson(Map<String, dynamic> json) {
    return NpsSurvicateModel(
      id: json['id'] as int?,
      userId: json['userId'] as int?,
      // ✅ Backend pode enviar 'event' ou 'type' - aceita ambos
      event: (json['event'] ?? json['type']) as String?,
      sendAt: json['sendAt'] as String?,
      value: json['value'] as int?,
      comment: json['comment'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      // ✅ Backend envia 'show' ao invés de 'hasViewed' - inverte a lógica
      hasAnswered: json['hasAnswered'] as bool? ?? false,
      hasViewed: json['hasViewed'] as bool? ?? !(json['show'] as bool? ?? false),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'event': event,
      'sendAt': sendAt,
      'value': value,
      'comment': comment,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'hasAnswered': hasAnswered,
      'hasViewed': hasViewed,
    };
  }

  NpsSurvicateModel copyWith({
    int? id,
    int? userId,
    String? event,
    String? sendAt,
    int? value,
    String? comment,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? hasAnswered,
    bool? hasViewed,
  }) {
    return NpsSurvicateModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      event: event ?? this.event,
      sendAt: sendAt ?? this.sendAt,
      value: value ?? this.value,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hasAnswered: hasAnswered ?? this.hasAnswered,
      hasViewed: hasViewed ?? this.hasViewed,
    );
  }

  /// Factory para criar um modelo vazio
  factory NpsSurvicateModel.empty() {
    return const NpsSurvicateModel(hasAnswered: false, hasViewed: false);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NpsSurvicateModel &&
        other.id == id &&
        other.userId == userId &&
        other.event == event &&
        other.sendAt == sendAt &&
        other.value == value &&
        other.comment == comment &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.hasAnswered == hasAnswered &&
        other.hasViewed == hasViewed;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      userId,
      event,
      sendAt,
      value,
      comment,
      createdAt,
      updatedAt,
      hasAnswered,
      hasViewed,
    );
  }

  @override
  String toString() {
    return 'NpsSurveyModel(id: $id, event: $event, hasAnswered: $hasAnswered, hasViewed: $hasViewed, shouldShow: $shouldShowSurvey,)';
  }
}
