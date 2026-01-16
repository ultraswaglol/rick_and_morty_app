import 'package:hive/hive.dart';
import '../../domain/entities/character_entity.dart';

part 'character_model.g.dart';

@HiveType(typeId: 1)
class CharacterModel {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String status;

  @HiveField(3)
  final String species;

  @HiveField(4)
  final String gender;

  @HiveField(5)
  final String originName;

  @HiveField(6)
  final String locationName;

  @HiveField(7)
  final String imageUrl;

  @HiveField(8)
  final bool isFavorite;

  const CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.originName,
    required this.locationName,
    required this.imageUrl,
    this.isFavorite = false,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      gender: json['gender'],
      originName: json['origin']?['name'] ?? 'Unknown',
      locationName: json['location']?['name'] ?? 'Unknown',
      imageUrl: json['image'],
      isFavorite: false,
    );
  }

  factory CharacterModel.fromEntity(CharacterEntity entity) {
    return CharacterModel(
      id: entity.id,
      name: entity.name,
      status: entity.status,
      species: entity.species,
      gender: entity.gender,
      originName: entity.originName,
      locationName: entity.locationName,
      imageUrl: entity.imageUrl,
      isFavorite: entity.isFavorite,
    );
  }

  CharacterEntity toEntity() {
    return CharacterEntity(
      id: id,
      name: name,
      status: status,
      species: species,
      gender: gender,
      originName: originName,
      locationName: locationName,
      imageUrl: imageUrl,
      isFavorite: isFavorite,
    );
  }

  CharacterModel copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? gender,
    String? originName,
    String? locationName,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return CharacterModel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      gender: gender ?? this.gender,
      originName: originName ?? this.originName,
      locationName: locationName ?? this.locationName,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
