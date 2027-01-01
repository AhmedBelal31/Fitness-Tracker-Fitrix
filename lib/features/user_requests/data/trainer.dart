import 'package:flutter/material.dart';

class Trainer {
  final String id;
  final String name;
  final String? email;
  final String? phoneNumber;
  final int gender; // 1 = Male, 2 = Female
  final bool hasRequestPending;
  final bool isInRelation;
  final String? image;

  Trainer({
    required this.id,
    required this.name,
    this.email,
    this.image,
    this.phoneNumber,
    required this.gender,
    this.hasRequestPending = false,
    this.isInRelation = false,
  });

  factory Trainer.fromJson(Map<String, dynamic> json) {
    return Trainer(
      id: json['userId'] ?? '',
      name: json['userName'] ?? 'Unknown Trainer',
      email: json['email'],
      image: json['image'],
      phoneNumber: json['phoneNumber'],
      gender: json['gender'] ?? 1,
      hasRequestPending: json['hasRequestPending'] ?? false,
      isInRelation: json['isInRelation'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': id,
      'userName': name,
      'email': email,
      'image': image,
      'phoneNumber': phoneNumber,
      'gender': gender,
      'hasRequestPending': hasRequestPending,
      'isInRelation': isInRelation,
    };
  }

  Trainer copyWith({
    String? id,
    String? name,
    String? email,
    String? image,
    String? phoneNumber,
    int? gender,
    bool? hasRequestPending,
    bool? isInRelation,
  }) {
    return Trainer(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      image: image ?? this.image,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      hasRequestPending: hasRequestPending ?? this.hasRequestPending,
      isInRelation: isInRelation ?? this.isInRelation,
    );
  }

  String get genderText => gender == 1 ? 'Male' : 'Female';

  IconData get genderIcon => gender == 1 ? Icons.male : Icons.female;
}
