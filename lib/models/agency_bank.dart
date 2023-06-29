class AgencyBank {
  final int id;
  final String name;
  final String code;
  final String createdAt;
  final String updatedAt;

  AgencyBank.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['nome'],
        code = map['codigo'],
        createdAt = map['createdAt'],
        updatedAt = map['updatedAt'];

  AgencyBank({
    required this.id,
    required this.name,
    required this.code,
    required this.createdAt,
    required this.updatedAt,
  });

  static List<AgencyBank> fromMaps(List<dynamic> maps) {
    return maps.map((map) => AgencyBank.fromMap(map)).toList();
  }
}
