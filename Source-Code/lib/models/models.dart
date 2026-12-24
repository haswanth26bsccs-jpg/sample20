import 'package:flutter/material.dart';

enum VenomClassification {
  medicallySignificantVenomous,
  mildlyVenomous,
  nonVenomous,
  unknown,
}

extension VenomClassificationX on VenomClassification {
  String get label {
    switch (this) {
      case VenomClassification.medicallySignificantVenomous:
        return 'Medically Significant Venomous';
      case VenomClassification.mildlyVenomous:
        return 'Mildly Venomous';
      case VenomClassification.nonVenomous:
        return 'Non-Venomous';
      case VenomClassification.unknown:
        return 'Unknown / Unverified';
    }
  }
}

enum IdentificationStatus {
  demoIdentified,
  inconclusive,
  unavailable,
}

enum RescueRequestStatus {
  contactNotAttempted,
  contactAttempted,
  assistanceConfirmedByUser,
  resolvedByUser,
  cancelled,
}

extension RescueRequestStatusX on RescueRequestStatus {
  String get label {
    switch (this) {
      case RescueRequestStatus.contactNotAttempted:
        return 'Contact Not Attempted';
      case RescueRequestStatus.contactAttempted:
        return 'Contact Attempted';
      case RescueRequestStatus.assistanceConfirmedByUser:
        return 'Assistance Confirmed by User';
      case RescueRequestStatus.resolvedByUser:
        return 'Resolved by User';
      case RescueRequestStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class UserAccount {
  final String id;
  final String name;
  final String email;
  final String passwordHash;
  final String salt;
  final bool isGuest;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.salt,
    required this.isGuest,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserAccount.guest() {
    final now = DateTime.now();
    return UserAccount(
      id: 'guest',
      name: 'Guest User',
      email: '',
      passwordHash: '',
      salt: '',
      isGuest: true,
      createdAt: now,
      updatedAt: now,
    );
  }

  UserAccount copyWith({
    String? name,
    String? email,
    String? passwordHash,
    String? salt,
    DateTime? updatedAt,
  }) {
    return UserAccount(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      isGuest: isGuest,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'passwordHash': passwordHash,
        'salt': salt,
        'isGuest': isGuest,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) => UserAccount(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String? ?? '',
        passwordHash: json['passwordHash'] as String? ?? '',
        salt: json['salt'] as String? ?? '',
        isGuest: json['isGuest'] as bool? ?? false,
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );
}

class SnakeSpecies {
  final String id;
  final String commonName;
  final String scientificName;
  final List<String> regionalNames;
  final VenomClassification venomClassification;
  final String description;
  final String habitat;
  final String distribution;
  final String behaviour;
  final String safetyRecommendations;
  final List<String> sources;

  const SnakeSpecies({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required this.regionalNames,
    required this.venomClassification,
    required this.description,
    required this.habitat,
    required this.distribution,
    required this.behaviour,
    required this.safetyRecommendations,
    required this.sources,
  });
}

class IdentificationRecord {
  final String id;
  final String userId;
  final String? imagePath;
  final bool isDemo;
  final String? demoSampleId;
  final IdentificationStatus status;
  final String? possibleSpeciesId;
  final List<String> alternativeSpeciesIds;
  final String? modelNote;
  final String userNotes;
  final DateTime timestamp;

  const IdentificationRecord({
    required this.id,
    required this.userId,
    this.imagePath,
    required this.isDemo,
    this.demoSampleId,
    required this.status,
    this.possibleSpeciesId,
    this.alternativeSpeciesIds = const [],
    this.modelNote,
    this.userNotes = '',
    required this.timestamp,
  });

  IdentificationRecord copyWith({String? userNotes}) => IdentificationRecord(
        id: id,
        userId: userId,
        imagePath: imagePath,
        isDemo: isDemo,
        demoSampleId: demoSampleId,
        status: status,
        possibleSpeciesId: possibleSpeciesId,
        alternativeSpeciesIds: alternativeSpeciesIds,
        modelNote: modelNote,
        userNotes: userNotes ?? this.userNotes,
        timestamp: timestamp,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'imagePath': imagePath,
        'isDemo': isDemo,
        'demoSampleId': demoSampleId,
        'status': status.name,
        'possibleSpeciesId': possibleSpeciesId,
        'alternativeSpeciesIds': alternativeSpeciesIds,
        'modelNote': modelNote,
        'userNotes': userNotes,
        'timestamp': timestamp.toIso8601String(),
      };

  factory IdentificationRecord.fromJson(Map<String, dynamic> json) =>
      IdentificationRecord(
        id: json['id'] as String,
        userId: json['userId'] as String? ?? 'guest',
        imagePath: json['imagePath'] as String?,
        isDemo: json['isDemo'] as bool? ?? false,
        demoSampleId: json['demoSampleId'] as String?,
        status: IdentificationStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => IdentificationStatus.inconclusive,
        ),
        possibleSpeciesId: json['possibleSpeciesId'] as String?,
        alternativeSpeciesIds: (json['alternativeSpeciesIds'] as List<dynamic>?)
                ?.cast<String>() ??
            const [],
        modelNote: json['modelNote'] as String?,
        userNotes: json['userNotes'] as String? ?? '',
        timestamp: DateTime.parse(json['timestamp'] as String),
      );
}

class RescuerRecord {
  final String id;
  final String name;
  final String organization;
  final String city;
  final String district;
  final String state;
  final String phone;
  final String serviceArea;
  final String verificationStatus;
  final String source;
  final String lastVerifiedDate;
  final bool isDemo;
  final double? latitude;
  final double? longitude;
  final String? availabilityNote;

  const RescuerRecord({
    required this.id,
    required this.name,
    required this.organization,
    required this.city,
    required this.district,
    required this.state,
    required this.phone,
    required this.serviceArea,
    required this.verificationStatus,
    required this.source,
    required this.lastVerifiedDate,
    required this.isDemo,
    this.latitude,
    this.longitude,
    this.availabilityNote,
  });
}

class RescueRequest {
  final String id;
  final String userId;
  final String rescuerId;
  final String rescuerName;
  final String approximateLocation;
  final String category;
  final String description;
  final RescueRequestStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const RescueRequest({
    required this.id,
    required this.userId,
    required this.rescuerId,
    required this.rescuerName,
    required this.approximateLocation,
    required this.category,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  RescueRequest copyWith({RescueRequestStatus? status}) => RescueRequest(
        id: id,
        userId: userId,
        rescuerId: rescuerId,
        rescuerName: rescuerName,
        approximateLocation: approximateLocation,
        category: category,
        description: description,
        status: status ?? this.status,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'rescuerId': rescuerId,
        'rescuerName': rescuerName,
        'approximateLocation': approximateLocation,
        'category': category,
        'description': description,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory RescueRequest.fromJson(Map<String, dynamic> json) => RescueRequest(
        id: json['id'] as String,
        userId: json['userId'] as String? ?? 'guest',
        rescuerId: json['rescuerId'] as String,
        rescuerName: json['rescuerName'] as String,
        approximateLocation: json['approximateLocation'] as String,
        category: json['category'] as String,
        description: json['description'] as String? ?? '',
        status: RescueRequestStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => RescueRequestStatus.contactNotAttempted,
        ),
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );
}

class EncounterReport {
  final String id;
  final String userId;
  final DateTime encounterAt;
  final String approximateLocation;
  final String category;
  final String possibleSpecies;
  final String identificationStatus;
  final String description;
  final bool rescueContactAttempted;
  final String resolution;
  final DateTime createdAt;
  final DateTime updatedAt;

  const EncounterReport({
    required this.id,
    required this.userId,
    required this.encounterAt,
    required this.approximateLocation,
    required this.category,
    required this.possibleSpecies,
    required this.identificationStatus,
    required this.description,
    required this.rescueContactAttempted,
    required this.resolution,
    required this.createdAt,
    required this.updatedAt,
  });

  EncounterReport copyWith({
    String? approximateLocation,
    String? category,
    String? possibleSpecies,
    String? identificationStatus,
    String? description,
    bool? rescueContactAttempted,
    String? resolution,
  }) =>
      EncounterReport(
        id: id,
        userId: userId,
        encounterAt: encounterAt,
        approximateLocation: approximateLocation ?? this.approximateLocation,
        category: category ?? this.category,
        possibleSpecies: possibleSpecies ?? this.possibleSpecies,
        identificationStatus: identificationStatus ?? this.identificationStatus,
        description: description ?? this.description,
        rescueContactAttempted:
            rescueContactAttempted ?? this.rescueContactAttempted,
        resolution: resolution ?? this.resolution,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'encounterAt': encounterAt.toIso8601String(),
        'approximateLocation': approximateLocation,
        'category': category,
        'possibleSpecies': possibleSpecies,
        'identificationStatus': identificationStatus,
        'description': description,
        'rescueContactAttempted': rescueContactAttempted,
        'resolution': resolution,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory EncounterReport.fromJson(Map<String, dynamic> json) =>
      EncounterReport(
        id: json['id'] as String,
        userId: json['userId'] as String? ?? 'guest',
        encounterAt: DateTime.parse(json['encounterAt'] as String),
        approximateLocation: json['approximateLocation'] as String,
        category: json['category'] as String,
        possibleSpecies: json['possibleSpecies'] as String? ?? 'Unknown',
        identificationStatus:
            json['identificationStatus'] as String? ?? 'Not Identified',
        description: json['description'] as String? ?? '',
        rescueContactAttempted:
            json['rescueContactAttempted'] as bool? ?? false,
        resolution: json['resolution'] as String? ?? 'Observed Only',
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );
}

class EmergencyContact {
  final String id;
  final String userId;
  final String name;
  final String role;
  final String phone;
  final DateTime createdAt;

  const EmergencyContact({
    required this.id,
    required this.userId,
    required this.name,
    required this.role,
    required this.phone,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'name': name,
        'role': role,
        'phone': phone,
        'createdAt': createdAt.toIso8601String(),
      };

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        id: json['id'] as String,
        userId: json['userId'] as String? ?? 'guest',
        name: json['name'] as String,
        role: json['role'] as String,
        phone: json['phone'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class UserPreferences {
  final ThemeMode themeMode;
  final String localeCode;
  final bool retainImages;
  final bool onboardingSeen;

  const UserPreferences({
    this.themeMode = ThemeMode.system,
    this.localeCode = 'en',
    this.retainImages = true,
    this.onboardingSeen = false,
  });

  UserPreferences copyWith({
    ThemeMode? themeMode,
    String? localeCode,
    bool? retainImages,
    bool? onboardingSeen,
  }) {
    return UserPreferences(
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      retainImages: retainImages ?? this.retainImages,
      onboardingSeen: onboardingSeen ?? this.onboardingSeen,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'localeCode': localeCode,
        'retainImages': retainImages,
        'onboardingSeen': onboardingSeen,
      };

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      UserPreferences(
        themeMode: ThemeMode.values.firstWhere(
          (e) => e.name == json['themeMode'],
          orElse: () => ThemeMode.system,
        ),
        localeCode: json['localeCode'] as String? ?? 'en',
        retainImages: json['retainImages'] as bool? ?? true,
        onboardingSeen: json['onboardingSeen'] as bool? ?? false,
      );
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
