class WasteStream {
  const WasteStream({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    required this.colorHex,
    this.isCustom = false,
  });

  final String id;
  final String name;
  final String description;
  final String iconName;
  final String colorHex;
  final bool isCustom;

  static const generalWaste = WasteStream(
    id: 'general_waste',
    name: 'General Waste',
    description: 'Mixed household waste that cannot be recycled or composted.',
    iconName: 'delete',
    colorHex: '#2E7D32',
  );

  static const recycling = WasteStream(
    id: 'recycling',
    name: 'Recycling',
    description: 'Recyclable household packaging and materials.',
    iconName: 'recycling',
    colorHex: '#1976D2',
  );

  static const organicFoodWaste = WasteStream(
    id: 'organic_food_waste',
    name: 'Organic/Food Waste',
    description: 'Food scraps and other compostable household waste.',
    iconName: 'compost',
    colorHex: '#6D4C41',
  );

  static const glass = WasteStream(
    id: 'glass',
    name: 'Glass',
    description: 'Glass bottles, jars, and other recyclable glass items.',
    iconName: 'wine_bar',
    colorHex: '#00897B',
  );

  static const paperCardboard = WasteStream(
    id: 'paper_cardboard',
    name: 'Paper/Cardboard',
    description: 'Paper, newspapers, cardboard, and paper packaging.',
    iconName: 'article',
    colorHex: '#F9A825',
  );

  static const gardenWaste = WasteStream(
    id: 'garden_waste',
    name: 'Garden Waste',
    description: 'Grass, leaves, branches, and other garden waste.',
    iconName: 'yard',
    colorHex: '#558B2F',
  );

  static const builtIn = <WasteStream>[
    generalWaste,
    recycling,
    organicFoodWaste,
    glass,
    paperCardboard,
    gardenWaste,
  ];

  factory WasteStream.fromJson(Map<String, dynamic> json) {
    return WasteStream(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      iconName: json['iconName'] as String,
      colorHex: json['colorHex'] as String,
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'isCustom': isCustom,
    };
  }

  WasteStream copyWith({
    String? id,
    String? name,
    String? description,
    String? iconName,
    String? colorHex,
    bool? isCustom,
  }) {
    return WasteStream(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is WasteStream &&
            id == other.id &&
            name == other.name &&
            description == other.description &&
            iconName == other.iconName &&
            colorHex == other.colorHex &&
            isCustom == other.isCustom;
  }

  @override
  int get hashCode =>
      Object.hash(id, name, description, iconName, colorHex, isCustom);

  @override
  String toString() {
    return 'WasteStream(id: $id, name: $name, description: $description, '
        'iconName: $iconName, colorHex: $colorHex, isCustom: $isCustom)';
  }
}
