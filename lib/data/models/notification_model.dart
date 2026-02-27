import 'package:equatable/equatable.dart';

class NotificationModel extends Equatable {
  final int? id;
  final String? title;
  final String? description;
  final String? image;
  final String? type;
  final String? language;
  final String? category;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final CountryModel? country;

  const NotificationModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.type,
    this.language,
    this.category,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.country,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      image: json['image']?.toString(),
      type: json['type']?.toString(),
      language: json['language']?.toString(),
      category: json['category']?.toString(),
      status: json['status']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      country: json['country'] != null 
          ? CountryModel.fromJson(json['country']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'type': type,
      'language': language,
      'category': category,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'country': country?.toJson(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        image,
        type,
        language,
        category,
        status,
        createdAt,
        updatedAt,
        country,
      ];
}

class CountryModel extends Equatable {
  final int? id;
  final String? name;
  final StateModel? state;

  const CountryModel({
    this.id,
    this.name,
    this.state,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'],
      name: json['name']?.toString(),
      state: json['state'] != null ? StateModel.fromJson(json['state']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'state': state?.toJson(),
    };
  }

  @override
  List<Object?> get props => [id, name, state];
}

class StateModel extends Equatable {
  final int? id;
  final String? name;

  const StateModel({
    this.id,
    this.name,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      id: json['id'],
      name: json['name']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  @override
  List<Object?> get props => [id, name];
}
