// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $DoctorProfileTableTable extends DoctorProfileTable
    with TableInfo<$DoctorProfileTableTable, DoctorProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _slmcRegistrationNoMeta =
      const VerificationMeta('slmcRegistrationNo');
  @override
  late final GeneratedColumn<String> slmcRegistrationNo =
      GeneratedColumn<String>(
        'slmc_registration_no',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _qualificationsMeta = const VerificationMeta(
    'qualifications',
  );
  @override
  late final GeneratedColumn<String> qualifications = GeneratedColumn<String>(
    'qualifications',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicNameMeta = const VerificationMeta(
    'clinicName',
  );
  @override
  late final GeneratedColumn<String> clinicName = GeneratedColumn<String>(
    'clinic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicAddressMeta = const VerificationMeta(
    'clinicAddress',
  );
  @override
  late final GeneratedColumn<String> clinicAddress = GeneratedColumn<String>(
    'clinic_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicPhoneMeta = const VerificationMeta(
    'clinicPhone',
  );
  @override
  late final GeneratedColumn<String> clinicPhone = GeneratedColumn<String>(
    'clinic_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _signatureImagePathMeta =
      const VerificationMeta('signatureImagePath');
  @override
  late final GeneratedColumn<String> signatureImagePath =
      GeneratedColumn<String>(
        'signature_image_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _prescriptionFooterMeta =
      const VerificationMeta('prescriptionFooter');
  @override
  late final GeneratedColumn<String> prescriptionFooter =
      GeneratedColumn<String>(
        'prescription_footer',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _defaultLanguageMeta = const VerificationMeta(
    'defaultLanguage',
  );
  @override
  late final GeneratedColumn<String> defaultLanguage = GeneratedColumn<String>(
    'default_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fullName,
    slmcRegistrationNo,
    qualifications,
    clinicName,
    clinicAddress,
    clinicPhone,
    signatureImagePath,
    prescriptionFooter,
    defaultLanguage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoctorProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('slmc_registration_no')) {
      context.handle(
        _slmcRegistrationNoMeta,
        slmcRegistrationNo.isAcceptableOrUnknown(
          data['slmc_registration_no']!,
          _slmcRegistrationNoMeta,
        ),
      );
    }
    if (data.containsKey('qualifications')) {
      context.handle(
        _qualificationsMeta,
        qualifications.isAcceptableOrUnknown(
          data['qualifications']!,
          _qualificationsMeta,
        ),
      );
    }
    if (data.containsKey('clinic_name')) {
      context.handle(
        _clinicNameMeta,
        clinicName.isAcceptableOrUnknown(data['clinic_name']!, _clinicNameMeta),
      );
    }
    if (data.containsKey('clinic_address')) {
      context.handle(
        _clinicAddressMeta,
        clinicAddress.isAcceptableOrUnknown(
          data['clinic_address']!,
          _clinicAddressMeta,
        ),
      );
    }
    if (data.containsKey('clinic_phone')) {
      context.handle(
        _clinicPhoneMeta,
        clinicPhone.isAcceptableOrUnknown(
          data['clinic_phone']!,
          _clinicPhoneMeta,
        ),
      );
    }
    if (data.containsKey('signature_image_path')) {
      context.handle(
        _signatureImagePathMeta,
        signatureImagePath.isAcceptableOrUnknown(
          data['signature_image_path']!,
          _signatureImagePathMeta,
        ),
      );
    }
    if (data.containsKey('prescription_footer')) {
      context.handle(
        _prescriptionFooterMeta,
        prescriptionFooter.isAcceptableOrUnknown(
          data['prescription_footer']!,
          _prescriptionFooterMeta,
        ),
      );
    }
    if (data.containsKey('default_language')) {
      context.handle(
        _defaultLanguageMeta,
        defaultLanguage.isAcceptableOrUnknown(
          data['default_language']!,
          _defaultLanguageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoctorProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      slmcRegistrationNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slmc_registration_no'],
      )!,
      qualifications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qualifications'],
      )!,
      clinicName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic_name'],
      )!,
      clinicAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic_address'],
      )!,
      clinicPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic_phone'],
      )!,
      signatureImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_image_path'],
      ),
      prescriptionFooter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_footer'],
      )!,
      defaultLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_language'],
      )!,
    );
  }

  @override
  $DoctorProfileTableTable createAlias(String alias) {
    return $DoctorProfileTableTable(attachedDatabase, alias);
  }
}

class DoctorProfile extends DataClass implements Insertable<DoctorProfile> {
  final int id;
  final String fullName;
  final String slmcRegistrationNo;
  final String qualifications;
  final String clinicName;
  final String clinicAddress;
  final String clinicPhone;
  final String? signatureImagePath;
  final String prescriptionFooter;
  final String defaultLanguage;
  const DoctorProfile({
    required this.id,
    required this.fullName,
    required this.slmcRegistrationNo,
    required this.qualifications,
    required this.clinicName,
    required this.clinicAddress,
    required this.clinicPhone,
    this.signatureImagePath,
    required this.prescriptionFooter,
    required this.defaultLanguage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['slmc_registration_no'] = Variable<String>(slmcRegistrationNo);
    map['qualifications'] = Variable<String>(qualifications);
    map['clinic_name'] = Variable<String>(clinicName);
    map['clinic_address'] = Variable<String>(clinicAddress);
    map['clinic_phone'] = Variable<String>(clinicPhone);
    if (!nullToAbsent || signatureImagePath != null) {
      map['signature_image_path'] = Variable<String>(signatureImagePath);
    }
    map['prescription_footer'] = Variable<String>(prescriptionFooter);
    map['default_language'] = Variable<String>(defaultLanguage);
    return map;
  }

  DoctorProfileTableCompanion toCompanion(bool nullToAbsent) {
    return DoctorProfileTableCompanion(
      id: Value(id),
      fullName: Value(fullName),
      slmcRegistrationNo: Value(slmcRegistrationNo),
      qualifications: Value(qualifications),
      clinicName: Value(clinicName),
      clinicAddress: Value(clinicAddress),
      clinicPhone: Value(clinicPhone),
      signatureImagePath: signatureImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureImagePath),
      prescriptionFooter: Value(prescriptionFooter),
      defaultLanguage: Value(defaultLanguage),
    );
  }

  factory DoctorProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorProfile(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      slmcRegistrationNo: serializer.fromJson<String>(
        json['slmcRegistrationNo'],
      ),
      qualifications: serializer.fromJson<String>(json['qualifications']),
      clinicName: serializer.fromJson<String>(json['clinicName']),
      clinicAddress: serializer.fromJson<String>(json['clinicAddress']),
      clinicPhone: serializer.fromJson<String>(json['clinicPhone']),
      signatureImagePath: serializer.fromJson<String?>(
        json['signatureImagePath'],
      ),
      prescriptionFooter: serializer.fromJson<String>(
        json['prescriptionFooter'],
      ),
      defaultLanguage: serializer.fromJson<String>(json['defaultLanguage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'slmcRegistrationNo': serializer.toJson<String>(slmcRegistrationNo),
      'qualifications': serializer.toJson<String>(qualifications),
      'clinicName': serializer.toJson<String>(clinicName),
      'clinicAddress': serializer.toJson<String>(clinicAddress),
      'clinicPhone': serializer.toJson<String>(clinicPhone),
      'signatureImagePath': serializer.toJson<String?>(signatureImagePath),
      'prescriptionFooter': serializer.toJson<String>(prescriptionFooter),
      'defaultLanguage': serializer.toJson<String>(defaultLanguage),
    };
  }

  DoctorProfile copyWith({
    int? id,
    String? fullName,
    String? slmcRegistrationNo,
    String? qualifications,
    String? clinicName,
    String? clinicAddress,
    String? clinicPhone,
    Value<String?> signatureImagePath = const Value.absent(),
    String? prescriptionFooter,
    String? defaultLanguage,
  }) => DoctorProfile(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    slmcRegistrationNo: slmcRegistrationNo ?? this.slmcRegistrationNo,
    qualifications: qualifications ?? this.qualifications,
    clinicName: clinicName ?? this.clinicName,
    clinicAddress: clinicAddress ?? this.clinicAddress,
    clinicPhone: clinicPhone ?? this.clinicPhone,
    signatureImagePath: signatureImagePath.present
        ? signatureImagePath.value
        : this.signatureImagePath,
    prescriptionFooter: prescriptionFooter ?? this.prescriptionFooter,
    defaultLanguage: defaultLanguage ?? this.defaultLanguage,
  );
  DoctorProfile copyWithCompanion(DoctorProfileTableCompanion data) {
    return DoctorProfile(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      slmcRegistrationNo: data.slmcRegistrationNo.present
          ? data.slmcRegistrationNo.value
          : this.slmcRegistrationNo,
      qualifications: data.qualifications.present
          ? data.qualifications.value
          : this.qualifications,
      clinicName: data.clinicName.present
          ? data.clinicName.value
          : this.clinicName,
      clinicAddress: data.clinicAddress.present
          ? data.clinicAddress.value
          : this.clinicAddress,
      clinicPhone: data.clinicPhone.present
          ? data.clinicPhone.value
          : this.clinicPhone,
      signatureImagePath: data.signatureImagePath.present
          ? data.signatureImagePath.value
          : this.signatureImagePath,
      prescriptionFooter: data.prescriptionFooter.present
          ? data.prescriptionFooter.value
          : this.prescriptionFooter,
      defaultLanguage: data.defaultLanguage.present
          ? data.defaultLanguage.value
          : this.defaultLanguage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorProfile(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('slmcRegistrationNo: $slmcRegistrationNo, ')
          ..write('qualifications: $qualifications, ')
          ..write('clinicName: $clinicName, ')
          ..write('clinicAddress: $clinicAddress, ')
          ..write('clinicPhone: $clinicPhone, ')
          ..write('signatureImagePath: $signatureImagePath, ')
          ..write('prescriptionFooter: $prescriptionFooter, ')
          ..write('defaultLanguage: $defaultLanguage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fullName,
    slmcRegistrationNo,
    qualifications,
    clinicName,
    clinicAddress,
    clinicPhone,
    signatureImagePath,
    prescriptionFooter,
    defaultLanguage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorProfile &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.slmcRegistrationNo == this.slmcRegistrationNo &&
          other.qualifications == this.qualifications &&
          other.clinicName == this.clinicName &&
          other.clinicAddress == this.clinicAddress &&
          other.clinicPhone == this.clinicPhone &&
          other.signatureImagePath == this.signatureImagePath &&
          other.prescriptionFooter == this.prescriptionFooter &&
          other.defaultLanguage == this.defaultLanguage);
}

class DoctorProfileTableCompanion extends UpdateCompanion<DoctorProfile> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> slmcRegistrationNo;
  final Value<String> qualifications;
  final Value<String> clinicName;
  final Value<String> clinicAddress;
  final Value<String> clinicPhone;
  final Value<String?> signatureImagePath;
  final Value<String> prescriptionFooter;
  final Value<String> defaultLanguage;
  const DoctorProfileTableCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.slmcRegistrationNo = const Value.absent(),
    this.qualifications = const Value.absent(),
    this.clinicName = const Value.absent(),
    this.clinicAddress = const Value.absent(),
    this.clinicPhone = const Value.absent(),
    this.signatureImagePath = const Value.absent(),
    this.prescriptionFooter = const Value.absent(),
    this.defaultLanguage = const Value.absent(),
  });
  DoctorProfileTableCompanion.insert({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.slmcRegistrationNo = const Value.absent(),
    this.qualifications = const Value.absent(),
    this.clinicName = const Value.absent(),
    this.clinicAddress = const Value.absent(),
    this.clinicPhone = const Value.absent(),
    this.signatureImagePath = const Value.absent(),
    this.prescriptionFooter = const Value.absent(),
    this.defaultLanguage = const Value.absent(),
  });
  static Insertable<DoctorProfile> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? slmcRegistrationNo,
    Expression<String>? qualifications,
    Expression<String>? clinicName,
    Expression<String>? clinicAddress,
    Expression<String>? clinicPhone,
    Expression<String>? signatureImagePath,
    Expression<String>? prescriptionFooter,
    Expression<String>? defaultLanguage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (slmcRegistrationNo != null)
        'slmc_registration_no': slmcRegistrationNo,
      if (qualifications != null) 'qualifications': qualifications,
      if (clinicName != null) 'clinic_name': clinicName,
      if (clinicAddress != null) 'clinic_address': clinicAddress,
      if (clinicPhone != null) 'clinic_phone': clinicPhone,
      if (signatureImagePath != null)
        'signature_image_path': signatureImagePath,
      if (prescriptionFooter != null) 'prescription_footer': prescriptionFooter,
      if (defaultLanguage != null) 'default_language': defaultLanguage,
    });
  }

  DoctorProfileTableCompanion copyWith({
    Value<int>? id,
    Value<String>? fullName,
    Value<String>? slmcRegistrationNo,
    Value<String>? qualifications,
    Value<String>? clinicName,
    Value<String>? clinicAddress,
    Value<String>? clinicPhone,
    Value<String?>? signatureImagePath,
    Value<String>? prescriptionFooter,
    Value<String>? defaultLanguage,
  }) {
    return DoctorProfileTableCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      slmcRegistrationNo: slmcRegistrationNo ?? this.slmcRegistrationNo,
      qualifications: qualifications ?? this.qualifications,
      clinicName: clinicName ?? this.clinicName,
      clinicAddress: clinicAddress ?? this.clinicAddress,
      clinicPhone: clinicPhone ?? this.clinicPhone,
      signatureImagePath: signatureImagePath ?? this.signatureImagePath,
      prescriptionFooter: prescriptionFooter ?? this.prescriptionFooter,
      defaultLanguage: defaultLanguage ?? this.defaultLanguage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (slmcRegistrationNo.present) {
      map['slmc_registration_no'] = Variable<String>(slmcRegistrationNo.value);
    }
    if (qualifications.present) {
      map['qualifications'] = Variable<String>(qualifications.value);
    }
    if (clinicName.present) {
      map['clinic_name'] = Variable<String>(clinicName.value);
    }
    if (clinicAddress.present) {
      map['clinic_address'] = Variable<String>(clinicAddress.value);
    }
    if (clinicPhone.present) {
      map['clinic_phone'] = Variable<String>(clinicPhone.value);
    }
    if (signatureImagePath.present) {
      map['signature_image_path'] = Variable<String>(signatureImagePath.value);
    }
    if (prescriptionFooter.present) {
      map['prescription_footer'] = Variable<String>(prescriptionFooter.value);
    }
    if (defaultLanguage.present) {
      map['default_language'] = Variable<String>(defaultLanguage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorProfileTableCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('slmcRegistrationNo: $slmcRegistrationNo, ')
          ..write('qualifications: $qualifications, ')
          ..write('clinicName: $clinicName, ')
          ..write('clinicAddress: $clinicAddress, ')
          ..write('clinicPhone: $clinicPhone, ')
          ..write('signatureImagePath: $signatureImagePath, ')
          ..write('prescriptionFooter: $prescriptionFooter, ')
          ..write('defaultLanguage: $defaultLanguage')
          ..write(')'))
        .toString();
  }
}

class $PatientsTableTable extends PatientsTable
    with TableInfo<$PatientsTableTable, Patient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayIdMeta = const VerificationMeta(
    'displayId',
  );
  @override
  late final GeneratedColumn<String> displayId = GeneratedColumn<String>(
    'display_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nicOrPassportMeta = const VerificationMeta(
    'nicOrPassport',
  );
  @override
  late final GeneratedColumn<String> nicOrPassport = GeneratedColumn<String>(
    'nic_or_passport',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emergencyContactNameMeta =
      const VerificationMeta('emergencyContactName');
  @override
  late final GeneratedColumn<String> emergencyContactName =
      GeneratedColumn<String>(
        'emergency_contact_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _emergencyContactPhoneMeta =
      const VerificationMeta('emergencyContactPhone');
  @override
  late final GeneratedColumn<String> emergencyContactPhone =
      GeneratedColumn<String>(
        'emergency_contact_phone',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayId,
    fullName,
    dateOfBirth,
    gender,
    nicOrPassport,
    phone,
    address,
    emergencyContactName,
    emergencyContactPhone,
    notes,
    createdAt,
    updatedAt,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Patient> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_id')) {
      context.handle(
        _displayIdMeta,
        displayId.isAcceptableOrUnknown(data['display_id']!, _displayIdMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('nic_or_passport')) {
      context.handle(
        _nicOrPassportMeta,
        nicOrPassport.isAcceptableOrUnknown(
          data['nic_or_passport']!,
          _nicOrPassportMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('emergency_contact_name')) {
      context.handle(
        _emergencyContactNameMeta,
        emergencyContactName.isAcceptableOrUnknown(
          data['emergency_contact_name']!,
          _emergencyContactNameMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact_phone')) {
      context.handle(
        _emergencyContactPhoneMeta,
        emergencyContactPhone.isAcceptableOrUnknown(
          data['emergency_contact_phone']!,
          _emergencyContactPhoneMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Patient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Patient(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      nicOrPassport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nic_or_passport'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      emergencyContactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_name'],
      )!,
      emergencyContactPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_phone'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $PatientsTableTable createAlias(String alias) {
    return $PatientsTableTable(attachedDatabase, alias);
  }
}

class Patient extends DataClass implements Insertable<Patient> {
  final String id;
  final String displayId;
  final String fullName;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? nicOrPassport;
  final String phone;
  final String address;
  final String emergencyContactName;
  final String emergencyContactPhone;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isArchived;
  const Patient({
    required this.id,
    required this.displayId,
    required this.fullName,
    this.dateOfBirth,
    this.gender,
    this.nicOrPassport,
    required this.phone,
    required this.address,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_id'] = Variable<String>(displayId);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || nicOrPassport != null) {
      map['nic_or_passport'] = Variable<String>(nicOrPassport);
    }
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['emergency_contact_name'] = Variable<String>(emergencyContactName);
    map['emergency_contact_phone'] = Variable<String>(emergencyContactPhone);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  PatientsTableCompanion toCompanion(bool nullToAbsent) {
    return PatientsTableCompanion(
      id: Value(id),
      displayId: Value(displayId),
      fullName: Value(fullName),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      nicOrPassport: nicOrPassport == null && nullToAbsent
          ? const Value.absent()
          : Value(nicOrPassport),
      phone: Value(phone),
      address: Value(address),
      emergencyContactName: Value(emergencyContactName),
      emergencyContactPhone: Value(emergencyContactPhone),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isArchived: Value(isArchived),
    );
  }

  factory Patient.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Patient(
      id: serializer.fromJson<String>(json['id']),
      displayId: serializer.fromJson<String>(json['displayId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      gender: serializer.fromJson<String?>(json['gender']),
      nicOrPassport: serializer.fromJson<String?>(json['nicOrPassport']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      emergencyContactName: serializer.fromJson<String>(
        json['emergencyContactName'],
      ),
      emergencyContactPhone: serializer.fromJson<String>(
        json['emergencyContactPhone'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayId': serializer.toJson<String>(displayId),
      'fullName': serializer.toJson<String>(fullName),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'gender': serializer.toJson<String?>(gender),
      'nicOrPassport': serializer.toJson<String?>(nicOrPassport),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'emergencyContactName': serializer.toJson<String>(emergencyContactName),
      'emergencyContactPhone': serializer.toJson<String>(emergencyContactPhone),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  Patient copyWith({
    String? id,
    String? displayId,
    String? fullName,
    Value<DateTime?> dateOfBirth = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<String?> nicOrPassport = const Value.absent(),
    String? phone,
    String? address,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isArchived,
  }) => Patient(
    id: id ?? this.id,
    displayId: displayId ?? this.displayId,
    fullName: fullName ?? this.fullName,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    gender: gender.present ? gender.value : this.gender,
    nicOrPassport: nicOrPassport.present
        ? nicOrPassport.value
        : this.nicOrPassport,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    emergencyContactName: emergencyContactName ?? this.emergencyContactName,
    emergencyContactPhone: emergencyContactPhone ?? this.emergencyContactPhone,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isArchived: isArchived ?? this.isArchived,
  );
  Patient copyWithCompanion(PatientsTableCompanion data) {
    return Patient(
      id: data.id.present ? data.id.value : this.id,
      displayId: data.displayId.present ? data.displayId.value : this.displayId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      gender: data.gender.present ? data.gender.value : this.gender,
      nicOrPassport: data.nicOrPassport.present
          ? data.nicOrPassport.value
          : this.nicOrPassport,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      emergencyContactName: data.emergencyContactName.present
          ? data.emergencyContactName.value
          : this.emergencyContactName,
      emergencyContactPhone: data.emergencyContactPhone.present
          ? data.emergencyContactPhone.value
          : this.emergencyContactPhone,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Patient(')
          ..write('id: $id, ')
          ..write('displayId: $displayId, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('gender: $gender, ')
          ..write('nicOrPassport: $nicOrPassport, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayId,
    fullName,
    dateOfBirth,
    gender,
    nicOrPassport,
    phone,
    address,
    emergencyContactName,
    emergencyContactPhone,
    notes,
    createdAt,
    updatedAt,
    isArchived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Patient &&
          other.id == this.id &&
          other.displayId == this.displayId &&
          other.fullName == this.fullName &&
          other.dateOfBirth == this.dateOfBirth &&
          other.gender == this.gender &&
          other.nicOrPassport == this.nicOrPassport &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.emergencyContactName == this.emergencyContactName &&
          other.emergencyContactPhone == this.emergencyContactPhone &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isArchived == this.isArchived);
}

class PatientsTableCompanion extends UpdateCompanion<Patient> {
  final Value<String> id;
  final Value<String> displayId;
  final Value<String> fullName;
  final Value<DateTime?> dateOfBirth;
  final Value<String?> gender;
  final Value<String?> nicOrPassport;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> emergencyContactName;
  final Value<String> emergencyContactPhone;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const PatientsTableCompanion({
    this.id = const Value.absent(),
    this.displayId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.gender = const Value.absent(),
    this.nicOrPassport = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientsTableCompanion.insert({
    required String id,
    this.displayId = const Value.absent(),
    required String fullName,
    this.dateOfBirth = const Value.absent(),
    this.gender = const Value.absent(),
    this.nicOrPassport = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fullName = Value(fullName);
  static Insertable<Patient> custom({
    Expression<String>? id,
    Expression<String>? displayId,
    Expression<String>? fullName,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? gender,
    Expression<String>? nicOrPassport,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? emergencyContactName,
    Expression<String>? emergencyContactPhone,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayId != null) 'display_id': displayId,
      if (fullName != null) 'full_name': fullName,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (gender != null) 'gender': gender,
      if (nicOrPassport != null) 'nic_or_passport': nicOrPassport,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (emergencyContactName != null)
        'emergency_contact_name': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergency_contact_phone': emergencyContactPhone,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? displayId,
    Value<String>? fullName,
    Value<DateTime?>? dateOfBirth,
    Value<String?>? gender,
    Value<String?>? nicOrPassport,
    Value<String>? phone,
    Value<String>? address,
    Value<String>? emergencyContactName,
    Value<String>? emergencyContactPhone,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isArchived,
    Value<int>? rowid,
  }) {
    return PatientsTableCompanion(
      id: id ?? this.id,
      displayId: displayId ?? this.displayId,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      nicOrPassport: nicOrPassport ?? this.nicOrPassport,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayId.present) {
      map['display_id'] = Variable<String>(displayId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (nicOrPassport.present) {
      map['nic_or_passport'] = Variable<String>(nicOrPassport.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (emergencyContactName.present) {
      map['emergency_contact_name'] = Variable<String>(
        emergencyContactName.value,
      );
    }
    if (emergencyContactPhone.present) {
      map['emergency_contact_phone'] = Variable<String>(
        emergencyContactPhone.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientsTableCompanion(')
          ..write('id: $id, ')
          ..write('displayId: $displayId, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('gender: $gender, ')
          ..write('nicOrPassport: $nicOrPassport, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTableTable extends SessionsTable
    with TableInfo<$SessionsTableTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sessionDateMeta = const VerificationMeta(
    'sessionDate',
  );
  @override
  late final GeneratedColumn<DateTime> sessionDate = GeneratedColumn<DateTime>(
    'session_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('follow_up'),
  );
  static const VerificationMeta _chiefComplaintMeta = const VerificationMeta(
    'chiefComplaint',
  );
  @override
  late final GeneratedColumn<String> chiefComplaint = GeneratedColumn<String>(
    'chief_complaint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _historyOfPresentingIllnessMeta =
      const VerificationMeta('historyOfPresentingIllness');
  @override
  late final GeneratedColumn<String> historyOfPresentingIllness =
      GeneratedColumn<String>(
        'history_of_presenting_illness',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _pastPsychiatricHistoryMeta =
      const VerificationMeta('pastPsychiatricHistory');
  @override
  late final GeneratedColumn<String> pastPsychiatricHistory =
      GeneratedColumn<String>(
        'past_psychiatric_history',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _mentalStateExamMeta = const VerificationMeta(
    'mentalStateExam',
  );
  @override
  late final GeneratedColumn<String> mentalStateExam = GeneratedColumn<String>(
    'mental_state_exam',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _diagnosesMeta = const VerificationMeta(
    'diagnoses',
  );
  @override
  late final GeneratedColumn<String> diagnoses = GeneratedColumn<String>(
    'diagnoses',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _planMeta = const VerificationMeta('plan');
  @override
  late final GeneratedColumn<String> plan = GeneratedColumn<String>(
    'plan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _riskAssessmentMeta = const VerificationMeta(
    'riskAssessment',
  );
  @override
  late final GeneratedColumn<String> riskAssessment = GeneratedColumn<String>(
    'risk_assessment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _privateNotesMeta = const VerificationMeta(
    'privateNotes',
  );
  @override
  late final GeneratedColumn<String> privateNotes = GeneratedColumn<String>(
    'private_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    sessionDate,
    sessionType,
    chiefComplaint,
    historyOfPresentingIllness,
    pastPsychiatricHistory,
    mentalStateExam,
    diagnoses,
    plan,
    riskAssessment,
    privateNotes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('session_date')) {
      context.handle(
        _sessionDateMeta,
        sessionDate.isAcceptableOrUnknown(
          data['session_date']!,
          _sessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionDateMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    }
    if (data.containsKey('chief_complaint')) {
      context.handle(
        _chiefComplaintMeta,
        chiefComplaint.isAcceptableOrUnknown(
          data['chief_complaint']!,
          _chiefComplaintMeta,
        ),
      );
    }
    if (data.containsKey('history_of_presenting_illness')) {
      context.handle(
        _historyOfPresentingIllnessMeta,
        historyOfPresentingIllness.isAcceptableOrUnknown(
          data['history_of_presenting_illness']!,
          _historyOfPresentingIllnessMeta,
        ),
      );
    }
    if (data.containsKey('past_psychiatric_history')) {
      context.handle(
        _pastPsychiatricHistoryMeta,
        pastPsychiatricHistory.isAcceptableOrUnknown(
          data['past_psychiatric_history']!,
          _pastPsychiatricHistoryMeta,
        ),
      );
    }
    if (data.containsKey('mental_state_exam')) {
      context.handle(
        _mentalStateExamMeta,
        mentalStateExam.isAcceptableOrUnknown(
          data['mental_state_exam']!,
          _mentalStateExamMeta,
        ),
      );
    }
    if (data.containsKey('diagnoses')) {
      context.handle(
        _diagnosesMeta,
        diagnoses.isAcceptableOrUnknown(data['diagnoses']!, _diagnosesMeta),
      );
    }
    if (data.containsKey('plan')) {
      context.handle(
        _planMeta,
        plan.isAcceptableOrUnknown(data['plan']!, _planMeta),
      );
    }
    if (data.containsKey('risk_assessment')) {
      context.handle(
        _riskAssessmentMeta,
        riskAssessment.isAcceptableOrUnknown(
          data['risk_assessment']!,
          _riskAssessmentMeta,
        ),
      );
    }
    if (data.containsKey('private_notes')) {
      context.handle(
        _privateNotesMeta,
        privateNotes.isAcceptableOrUnknown(
          data['private_notes']!,
          _privateNotesMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      sessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}session_date'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      chiefComplaint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chief_complaint'],
      )!,
      historyOfPresentingIllness: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}history_of_presenting_illness'],
      )!,
      pastPsychiatricHistory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}past_psychiatric_history'],
      )!,
      mentalStateExam: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mental_state_exam'],
      )!,
      diagnoses: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diagnoses'],
      )!,
      plan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan'],
      )!,
      riskAssessment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}risk_assessment'],
      )!,
      privateNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}private_notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SessionsTableTable createAlias(String alias) {
    return $SessionsTableTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String patientId;
  final DateTime sessionDate;
  final String sessionType;
  final String chiefComplaint;
  final String historyOfPresentingIllness;
  final String pastPsychiatricHistory;
  final String mentalStateExam;
  final String diagnoses;
  final String plan;
  final String riskAssessment;
  final String privateNotes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Session({
    required this.id,
    required this.patientId,
    required this.sessionDate,
    required this.sessionType,
    required this.chiefComplaint,
    required this.historyOfPresentingIllness,
    required this.pastPsychiatricHistory,
    required this.mentalStateExam,
    required this.diagnoses,
    required this.plan,
    required this.riskAssessment,
    required this.privateNotes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['session_date'] = Variable<DateTime>(sessionDate);
    map['session_type'] = Variable<String>(sessionType);
    map['chief_complaint'] = Variable<String>(chiefComplaint);
    map['history_of_presenting_illness'] = Variable<String>(
      historyOfPresentingIllness,
    );
    map['past_psychiatric_history'] = Variable<String>(pastPsychiatricHistory);
    map['mental_state_exam'] = Variable<String>(mentalStateExam);
    map['diagnoses'] = Variable<String>(diagnoses);
    map['plan'] = Variable<String>(plan);
    map['risk_assessment'] = Variable<String>(riskAssessment);
    map['private_notes'] = Variable<String>(privateNotes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SessionsTableCompanion toCompanion(bool nullToAbsent) {
    return SessionsTableCompanion(
      id: Value(id),
      patientId: Value(patientId),
      sessionDate: Value(sessionDate),
      sessionType: Value(sessionType),
      chiefComplaint: Value(chiefComplaint),
      historyOfPresentingIllness: Value(historyOfPresentingIllness),
      pastPsychiatricHistory: Value(pastPsychiatricHistory),
      mentalStateExam: Value(mentalStateExam),
      diagnoses: Value(diagnoses),
      plan: Value(plan),
      riskAssessment: Value(riskAssessment),
      privateNotes: Value(privateNotes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      sessionDate: serializer.fromJson<DateTime>(json['sessionDate']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      chiefComplaint: serializer.fromJson<String>(json['chiefComplaint']),
      historyOfPresentingIllness: serializer.fromJson<String>(
        json['historyOfPresentingIllness'],
      ),
      pastPsychiatricHistory: serializer.fromJson<String>(
        json['pastPsychiatricHistory'],
      ),
      mentalStateExam: serializer.fromJson<String>(json['mentalStateExam']),
      diagnoses: serializer.fromJson<String>(json['diagnoses']),
      plan: serializer.fromJson<String>(json['plan']),
      riskAssessment: serializer.fromJson<String>(json['riskAssessment']),
      privateNotes: serializer.fromJson<String>(json['privateNotes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'sessionDate': serializer.toJson<DateTime>(sessionDate),
      'sessionType': serializer.toJson<String>(sessionType),
      'chiefComplaint': serializer.toJson<String>(chiefComplaint),
      'historyOfPresentingIllness': serializer.toJson<String>(
        historyOfPresentingIllness,
      ),
      'pastPsychiatricHistory': serializer.toJson<String>(
        pastPsychiatricHistory,
      ),
      'mentalStateExam': serializer.toJson<String>(mentalStateExam),
      'diagnoses': serializer.toJson<String>(diagnoses),
      'plan': serializer.toJson<String>(plan),
      'riskAssessment': serializer.toJson<String>(riskAssessment),
      'privateNotes': serializer.toJson<String>(privateNotes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Session copyWith({
    String? id,
    String? patientId,
    DateTime? sessionDate,
    String? sessionType,
    String? chiefComplaint,
    String? historyOfPresentingIllness,
    String? pastPsychiatricHistory,
    String? mentalStateExam,
    String? diagnoses,
    String? plan,
    String? riskAssessment,
    String? privateNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Session(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    sessionDate: sessionDate ?? this.sessionDate,
    sessionType: sessionType ?? this.sessionType,
    chiefComplaint: chiefComplaint ?? this.chiefComplaint,
    historyOfPresentingIllness:
        historyOfPresentingIllness ?? this.historyOfPresentingIllness,
    pastPsychiatricHistory:
        pastPsychiatricHistory ?? this.pastPsychiatricHistory,
    mentalStateExam: mentalStateExam ?? this.mentalStateExam,
    diagnoses: diagnoses ?? this.diagnoses,
    plan: plan ?? this.plan,
    riskAssessment: riskAssessment ?? this.riskAssessment,
    privateNotes: privateNotes ?? this.privateNotes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Session copyWithCompanion(SessionsTableCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      sessionDate: data.sessionDate.present
          ? data.sessionDate.value
          : this.sessionDate,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      chiefComplaint: data.chiefComplaint.present
          ? data.chiefComplaint.value
          : this.chiefComplaint,
      historyOfPresentingIllness: data.historyOfPresentingIllness.present
          ? data.historyOfPresentingIllness.value
          : this.historyOfPresentingIllness,
      pastPsychiatricHistory: data.pastPsychiatricHistory.present
          ? data.pastPsychiatricHistory.value
          : this.pastPsychiatricHistory,
      mentalStateExam: data.mentalStateExam.present
          ? data.mentalStateExam.value
          : this.mentalStateExam,
      diagnoses: data.diagnoses.present ? data.diagnoses.value : this.diagnoses,
      plan: data.plan.present ? data.plan.value : this.plan,
      riskAssessment: data.riskAssessment.present
          ? data.riskAssessment.value
          : this.riskAssessment,
      privateNotes: data.privateNotes.present
          ? data.privateNotes.value
          : this.privateNotes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('sessionType: $sessionType, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('historyOfPresentingIllness: $historyOfPresentingIllness, ')
          ..write('pastPsychiatricHistory: $pastPsychiatricHistory, ')
          ..write('mentalStateExam: $mentalStateExam, ')
          ..write('diagnoses: $diagnoses, ')
          ..write('plan: $plan, ')
          ..write('riskAssessment: $riskAssessment, ')
          ..write('privateNotes: $privateNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    patientId,
    sessionDate,
    sessionType,
    chiefComplaint,
    historyOfPresentingIllness,
    pastPsychiatricHistory,
    mentalStateExam,
    diagnoses,
    plan,
    riskAssessment,
    privateNotes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.sessionDate == this.sessionDate &&
          other.sessionType == this.sessionType &&
          other.chiefComplaint == this.chiefComplaint &&
          other.historyOfPresentingIllness == this.historyOfPresentingIllness &&
          other.pastPsychiatricHistory == this.pastPsychiatricHistory &&
          other.mentalStateExam == this.mentalStateExam &&
          other.diagnoses == this.diagnoses &&
          other.plan == this.plan &&
          other.riskAssessment == this.riskAssessment &&
          other.privateNotes == this.privateNotes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SessionsTableCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<DateTime> sessionDate;
  final Value<String> sessionType;
  final Value<String> chiefComplaint;
  final Value<String> historyOfPresentingIllness;
  final Value<String> pastPsychiatricHistory;
  final Value<String> mentalStateExam;
  final Value<String> diagnoses;
  final Value<String> plan;
  final Value<String> riskAssessment;
  final Value<String> privateNotes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SessionsTableCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.sessionDate = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.chiefComplaint = const Value.absent(),
    this.historyOfPresentingIllness = const Value.absent(),
    this.pastPsychiatricHistory = const Value.absent(),
    this.mentalStateExam = const Value.absent(),
    this.diagnoses = const Value.absent(),
    this.plan = const Value.absent(),
    this.riskAssessment = const Value.absent(),
    this.privateNotes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsTableCompanion.insert({
    required String id,
    required String patientId,
    required DateTime sessionDate,
    this.sessionType = const Value.absent(),
    this.chiefComplaint = const Value.absent(),
    this.historyOfPresentingIllness = const Value.absent(),
    this.pastPsychiatricHistory = const Value.absent(),
    this.mentalStateExam = const Value.absent(),
    this.diagnoses = const Value.absent(),
    this.plan = const Value.absent(),
    this.riskAssessment = const Value.absent(),
    this.privateNotes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       sessionDate = Value(sessionDate);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<DateTime>? sessionDate,
    Expression<String>? sessionType,
    Expression<String>? chiefComplaint,
    Expression<String>? historyOfPresentingIllness,
    Expression<String>? pastPsychiatricHistory,
    Expression<String>? mentalStateExam,
    Expression<String>? diagnoses,
    Expression<String>? plan,
    Expression<String>? riskAssessment,
    Expression<String>? privateNotes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (sessionDate != null) 'session_date': sessionDate,
      if (sessionType != null) 'session_type': sessionType,
      if (chiefComplaint != null) 'chief_complaint': chiefComplaint,
      if (historyOfPresentingIllness != null)
        'history_of_presenting_illness': historyOfPresentingIllness,
      if (pastPsychiatricHistory != null)
        'past_psychiatric_history': pastPsychiatricHistory,
      if (mentalStateExam != null) 'mental_state_exam': mentalStateExam,
      if (diagnoses != null) 'diagnoses': diagnoses,
      if (plan != null) 'plan': plan,
      if (riskAssessment != null) 'risk_assessment': riskAssessment,
      if (privateNotes != null) 'private_notes': privateNotes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<DateTime>? sessionDate,
    Value<String>? sessionType,
    Value<String>? chiefComplaint,
    Value<String>? historyOfPresentingIllness,
    Value<String>? pastPsychiatricHistory,
    Value<String>? mentalStateExam,
    Value<String>? diagnoses,
    Value<String>? plan,
    Value<String>? riskAssessment,
    Value<String>? privateNotes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SessionsTableCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      sessionDate: sessionDate ?? this.sessionDate,
      sessionType: sessionType ?? this.sessionType,
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      historyOfPresentingIllness:
          historyOfPresentingIllness ?? this.historyOfPresentingIllness,
      pastPsychiatricHistory:
          pastPsychiatricHistory ?? this.pastPsychiatricHistory,
      mentalStateExam: mentalStateExam ?? this.mentalStateExam,
      diagnoses: diagnoses ?? this.diagnoses,
      plan: plan ?? this.plan,
      riskAssessment: riskAssessment ?? this.riskAssessment,
      privateNotes: privateNotes ?? this.privateNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (sessionDate.present) {
      map['session_date'] = Variable<DateTime>(sessionDate.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (chiefComplaint.present) {
      map['chief_complaint'] = Variable<String>(chiefComplaint.value);
    }
    if (historyOfPresentingIllness.present) {
      map['history_of_presenting_illness'] = Variable<String>(
        historyOfPresentingIllness.value,
      );
    }
    if (pastPsychiatricHistory.present) {
      map['past_psychiatric_history'] = Variable<String>(
        pastPsychiatricHistory.value,
      );
    }
    if (mentalStateExam.present) {
      map['mental_state_exam'] = Variable<String>(mentalStateExam.value);
    }
    if (diagnoses.present) {
      map['diagnoses'] = Variable<String>(diagnoses.value);
    }
    if (plan.present) {
      map['plan'] = Variable<String>(plan.value);
    }
    if (riskAssessment.present) {
      map['risk_assessment'] = Variable<String>(riskAssessment.value);
    }
    if (privateNotes.present) {
      map['private_notes'] = Variable<String>(privateNotes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('sessionType: $sessionType, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('historyOfPresentingIllness: $historyOfPresentingIllness, ')
          ..write('pastPsychiatricHistory: $pastPsychiatricHistory, ')
          ..write('mentalStateExam: $mentalStateExam, ')
          ..write('diagnoses: $diagnoses, ')
          ..write('plan: $plan, ')
          ..write('riskAssessment: $riskAssessment, ')
          ..write('privateNotes: $privateNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTableTable extends MedicationsTable
    with TableInfo<$MedicationsTableTable, Medication> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genericNameMeta = const VerificationMeta(
    'genericName',
  );
  @override
  late final GeneratedColumn<String> genericName = GeneratedColumn<String>(
    'generic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localBrandNamesMeta = const VerificationMeta(
    'localBrandNames',
  );
  @override
  late final GeneratedColumn<String> localBrandNames = GeneratedColumn<String>(
    'local_brand_names',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _drugClassMeta = const VerificationMeta(
    'drugClass',
  );
  @override
  late final GeneratedColumn<String> drugClass = GeneratedColumn<String>(
    'drug_class',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _typicalDoseRangeMeta = const VerificationMeta(
    'typicalDoseRange',
  );
  @override
  late final GeneratedColumn<String> typicalDoseRange = GeneratedColumn<String>(
    'typical_dose_range',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _commonFrequenciesMeta = const VerificationMeta(
    'commonFrequencies',
  );
  @override
  late final GeneratedColumn<String> commonFrequencies =
      GeneratedColumn<String>(
        'common_frequencies',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _isControlledMeta = const VerificationMeta(
    'isControlled',
  );
  @override
  late final GeneratedColumn<bool> isControlled = GeneratedColumn<bool>(
    'is_controlled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_controlled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    genericName,
    localBrandNames,
    drugClass,
    typicalDoseRange,
    commonFrequencies,
    isControlled,
    isCustom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medication> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('generic_name')) {
      context.handle(
        _genericNameMeta,
        genericName.isAcceptableOrUnknown(
          data['generic_name']!,
          _genericNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_genericNameMeta);
    }
    if (data.containsKey('local_brand_names')) {
      context.handle(
        _localBrandNamesMeta,
        localBrandNames.isAcceptableOrUnknown(
          data['local_brand_names']!,
          _localBrandNamesMeta,
        ),
      );
    }
    if (data.containsKey('drug_class')) {
      context.handle(
        _drugClassMeta,
        drugClass.isAcceptableOrUnknown(data['drug_class']!, _drugClassMeta),
      );
    }
    if (data.containsKey('typical_dose_range')) {
      context.handle(
        _typicalDoseRangeMeta,
        typicalDoseRange.isAcceptableOrUnknown(
          data['typical_dose_range']!,
          _typicalDoseRangeMeta,
        ),
      );
    }
    if (data.containsKey('common_frequencies')) {
      context.handle(
        _commonFrequenciesMeta,
        commonFrequencies.isAcceptableOrUnknown(
          data['common_frequencies']!,
          _commonFrequenciesMeta,
        ),
      );
    }
    if (data.containsKey('is_controlled')) {
      context.handle(
        _isControlledMeta,
        isControlled.isAcceptableOrUnknown(
          data['is_controlled']!,
          _isControlledMeta,
        ),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medication map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medication(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      genericName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generic_name'],
      )!,
      localBrandNames: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_brand_names'],
      )!,
      drugClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drug_class'],
      )!,
      typicalDoseRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}typical_dose_range'],
      )!,
      commonFrequencies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}common_frequencies'],
      )!,
      isControlled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_controlled'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
    );
  }

  @override
  $MedicationsTableTable createAlias(String alias) {
    return $MedicationsTableTable(attachedDatabase, alias);
  }
}

class Medication extends DataClass implements Insertable<Medication> {
  final String id;
  final String genericName;
  final String localBrandNames;
  final String drugClass;
  final String typicalDoseRange;
  final String commonFrequencies;
  final bool isControlled;
  final bool isCustom;
  const Medication({
    required this.id,
    required this.genericName,
    required this.localBrandNames,
    required this.drugClass,
    required this.typicalDoseRange,
    required this.commonFrequencies,
    required this.isControlled,
    required this.isCustom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['generic_name'] = Variable<String>(genericName);
    map['local_brand_names'] = Variable<String>(localBrandNames);
    map['drug_class'] = Variable<String>(drugClass);
    map['typical_dose_range'] = Variable<String>(typicalDoseRange);
    map['common_frequencies'] = Variable<String>(commonFrequencies);
    map['is_controlled'] = Variable<bool>(isControlled);
    map['is_custom'] = Variable<bool>(isCustom);
    return map;
  }

  MedicationsTableCompanion toCompanion(bool nullToAbsent) {
    return MedicationsTableCompanion(
      id: Value(id),
      genericName: Value(genericName),
      localBrandNames: Value(localBrandNames),
      drugClass: Value(drugClass),
      typicalDoseRange: Value(typicalDoseRange),
      commonFrequencies: Value(commonFrequencies),
      isControlled: Value(isControlled),
      isCustom: Value(isCustom),
    );
  }

  factory Medication.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medication(
      id: serializer.fromJson<String>(json['id']),
      genericName: serializer.fromJson<String>(json['genericName']),
      localBrandNames: serializer.fromJson<String>(json['localBrandNames']),
      drugClass: serializer.fromJson<String>(json['drugClass']),
      typicalDoseRange: serializer.fromJson<String>(json['typicalDoseRange']),
      commonFrequencies: serializer.fromJson<String>(json['commonFrequencies']),
      isControlled: serializer.fromJson<bool>(json['isControlled']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'genericName': serializer.toJson<String>(genericName),
      'localBrandNames': serializer.toJson<String>(localBrandNames),
      'drugClass': serializer.toJson<String>(drugClass),
      'typicalDoseRange': serializer.toJson<String>(typicalDoseRange),
      'commonFrequencies': serializer.toJson<String>(commonFrequencies),
      'isControlled': serializer.toJson<bool>(isControlled),
      'isCustom': serializer.toJson<bool>(isCustom),
    };
  }

  Medication copyWith({
    String? id,
    String? genericName,
    String? localBrandNames,
    String? drugClass,
    String? typicalDoseRange,
    String? commonFrequencies,
    bool? isControlled,
    bool? isCustom,
  }) => Medication(
    id: id ?? this.id,
    genericName: genericName ?? this.genericName,
    localBrandNames: localBrandNames ?? this.localBrandNames,
    drugClass: drugClass ?? this.drugClass,
    typicalDoseRange: typicalDoseRange ?? this.typicalDoseRange,
    commonFrequencies: commonFrequencies ?? this.commonFrequencies,
    isControlled: isControlled ?? this.isControlled,
    isCustom: isCustom ?? this.isCustom,
  );
  Medication copyWithCompanion(MedicationsTableCompanion data) {
    return Medication(
      id: data.id.present ? data.id.value : this.id,
      genericName: data.genericName.present
          ? data.genericName.value
          : this.genericName,
      localBrandNames: data.localBrandNames.present
          ? data.localBrandNames.value
          : this.localBrandNames,
      drugClass: data.drugClass.present ? data.drugClass.value : this.drugClass,
      typicalDoseRange: data.typicalDoseRange.present
          ? data.typicalDoseRange.value
          : this.typicalDoseRange,
      commonFrequencies: data.commonFrequencies.present
          ? data.commonFrequencies.value
          : this.commonFrequencies,
      isControlled: data.isControlled.present
          ? data.isControlled.value
          : this.isControlled,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medication(')
          ..write('id: $id, ')
          ..write('genericName: $genericName, ')
          ..write('localBrandNames: $localBrandNames, ')
          ..write('drugClass: $drugClass, ')
          ..write('typicalDoseRange: $typicalDoseRange, ')
          ..write('commonFrequencies: $commonFrequencies, ')
          ..write('isControlled: $isControlled, ')
          ..write('isCustom: $isCustom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    genericName,
    localBrandNames,
    drugClass,
    typicalDoseRange,
    commonFrequencies,
    isControlled,
    isCustom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medication &&
          other.id == this.id &&
          other.genericName == this.genericName &&
          other.localBrandNames == this.localBrandNames &&
          other.drugClass == this.drugClass &&
          other.typicalDoseRange == this.typicalDoseRange &&
          other.commonFrequencies == this.commonFrequencies &&
          other.isControlled == this.isControlled &&
          other.isCustom == this.isCustom);
}

class MedicationsTableCompanion extends UpdateCompanion<Medication> {
  final Value<String> id;
  final Value<String> genericName;
  final Value<String> localBrandNames;
  final Value<String> drugClass;
  final Value<String> typicalDoseRange;
  final Value<String> commonFrequencies;
  final Value<bool> isControlled;
  final Value<bool> isCustom;
  final Value<int> rowid;
  const MedicationsTableCompanion({
    this.id = const Value.absent(),
    this.genericName = const Value.absent(),
    this.localBrandNames = const Value.absent(),
    this.drugClass = const Value.absent(),
    this.typicalDoseRange = const Value.absent(),
    this.commonFrequencies = const Value.absent(),
    this.isControlled = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsTableCompanion.insert({
    required String id,
    required String genericName,
    this.localBrandNames = const Value.absent(),
    this.drugClass = const Value.absent(),
    this.typicalDoseRange = const Value.absent(),
    this.commonFrequencies = const Value.absent(),
    this.isControlled = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       genericName = Value(genericName);
  static Insertable<Medication> custom({
    Expression<String>? id,
    Expression<String>? genericName,
    Expression<String>? localBrandNames,
    Expression<String>? drugClass,
    Expression<String>? typicalDoseRange,
    Expression<String>? commonFrequencies,
    Expression<bool>? isControlled,
    Expression<bool>? isCustom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (genericName != null) 'generic_name': genericName,
      if (localBrandNames != null) 'local_brand_names': localBrandNames,
      if (drugClass != null) 'drug_class': drugClass,
      if (typicalDoseRange != null) 'typical_dose_range': typicalDoseRange,
      if (commonFrequencies != null) 'common_frequencies': commonFrequencies,
      if (isControlled != null) 'is_controlled': isControlled,
      if (isCustom != null) 'is_custom': isCustom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? genericName,
    Value<String>? localBrandNames,
    Value<String>? drugClass,
    Value<String>? typicalDoseRange,
    Value<String>? commonFrequencies,
    Value<bool>? isControlled,
    Value<bool>? isCustom,
    Value<int>? rowid,
  }) {
    return MedicationsTableCompanion(
      id: id ?? this.id,
      genericName: genericName ?? this.genericName,
      localBrandNames: localBrandNames ?? this.localBrandNames,
      drugClass: drugClass ?? this.drugClass,
      typicalDoseRange: typicalDoseRange ?? this.typicalDoseRange,
      commonFrequencies: commonFrequencies ?? this.commonFrequencies,
      isControlled: isControlled ?? this.isControlled,
      isCustom: isCustom ?? this.isCustom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (genericName.present) {
      map['generic_name'] = Variable<String>(genericName.value);
    }
    if (localBrandNames.present) {
      map['local_brand_names'] = Variable<String>(localBrandNames.value);
    }
    if (drugClass.present) {
      map['drug_class'] = Variable<String>(drugClass.value);
    }
    if (typicalDoseRange.present) {
      map['typical_dose_range'] = Variable<String>(typicalDoseRange.value);
    }
    if (commonFrequencies.present) {
      map['common_frequencies'] = Variable<String>(commonFrequencies.value);
    }
    if (isControlled.present) {
      map['is_controlled'] = Variable<bool>(isControlled.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsTableCompanion(')
          ..write('id: $id, ')
          ..write('genericName: $genericName, ')
          ..write('localBrandNames: $localBrandNames, ')
          ..write('drugClass: $drugClass, ')
          ..write('typicalDoseRange: $typicalDoseRange, ')
          ..write('commonFrequencies: $commonFrequencies, ')
          ..write('isControlled: $isControlled, ')
          ..write('isCustom: $isCustom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionsTableTable extends PrescriptionsTable
    with TableInfo<$PrescriptionsTableTable, Prescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _issuedDateMeta = const VerificationMeta(
    'issuedDate',
  );
  @override
  late final GeneratedColumn<DateTime> issuedDate = GeneratedColumn<DateTime>(
    'issued_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _printCountMeta = const VerificationMeta(
    'printCount',
  );
  @override
  late final GeneratedColumn<int> printCount = GeneratedColumn<int>(
    'print_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastPrintedAtMeta = const VerificationMeta(
    'lastPrintedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPrintedAt =
      GeneratedColumn<DateTime>(
        'last_printed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isVoidMeta = const VerificationMeta('isVoid');
  @override
  late final GeneratedColumn<bool> isVoid = GeneratedColumn<bool>(
    'is_void',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_void" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    sessionId,
    issuedDate,
    language,
    printCount,
    lastPrintedAt,
    notes,
    isVoid,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prescription> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('issued_date')) {
      context.handle(
        _issuedDateMeta,
        issuedDate.isAcceptableOrUnknown(data['issued_date']!, _issuedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_issuedDateMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('print_count')) {
      context.handle(
        _printCountMeta,
        printCount.isAcceptableOrUnknown(data['print_count']!, _printCountMeta),
      );
    }
    if (data.containsKey('last_printed_at')) {
      context.handle(
        _lastPrintedAtMeta,
        lastPrintedAt.isAcceptableOrUnknown(
          data['last_printed_at']!,
          _lastPrintedAtMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_void')) {
      context.handle(
        _isVoidMeta,
        isVoid.isAcceptableOrUnknown(data['is_void']!, _isVoidMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prescription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      ),
      issuedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issued_date'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      printCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}print_count'],
      )!,
      lastPrintedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_printed_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isVoid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_void'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PrescriptionsTableTable createAlias(String alias) {
    return $PrescriptionsTableTable(attachedDatabase, alias);
  }
}

class Prescription extends DataClass implements Insertable<Prescription> {
  final String id;
  final String patientId;
  final String? sessionId;
  final DateTime issuedDate;
  final String language;
  final int printCount;
  final DateTime? lastPrintedAt;
  final String notes;
  final bool isVoid;
  final DateTime createdAt;
  const Prescription({
    required this.id,
    required this.patientId,
    this.sessionId,
    required this.issuedDate,
    required this.language,
    required this.printCount,
    this.lastPrintedAt,
    required this.notes,
    required this.isVoid,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<String>(sessionId);
    }
    map['issued_date'] = Variable<DateTime>(issuedDate);
    map['language'] = Variable<String>(language);
    map['print_count'] = Variable<int>(printCount);
    if (!nullToAbsent || lastPrintedAt != null) {
      map['last_printed_at'] = Variable<DateTime>(lastPrintedAt);
    }
    map['notes'] = Variable<String>(notes);
    map['is_void'] = Variable<bool>(isVoid);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PrescriptionsTableCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionsTableCompanion(
      id: Value(id),
      patientId: Value(patientId),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      issuedDate: Value(issuedDate),
      language: Value(language),
      printCount: Value(printCount),
      lastPrintedAt: lastPrintedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPrintedAt),
      notes: Value(notes),
      isVoid: Value(isVoid),
      createdAt: Value(createdAt),
    );
  }

  factory Prescription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prescription(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      sessionId: serializer.fromJson<String?>(json['sessionId']),
      issuedDate: serializer.fromJson<DateTime>(json['issuedDate']),
      language: serializer.fromJson<String>(json['language']),
      printCount: serializer.fromJson<int>(json['printCount']),
      lastPrintedAt: serializer.fromJson<DateTime?>(json['lastPrintedAt']),
      notes: serializer.fromJson<String>(json['notes']),
      isVoid: serializer.fromJson<bool>(json['isVoid']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'sessionId': serializer.toJson<String?>(sessionId),
      'issuedDate': serializer.toJson<DateTime>(issuedDate),
      'language': serializer.toJson<String>(language),
      'printCount': serializer.toJson<int>(printCount),
      'lastPrintedAt': serializer.toJson<DateTime?>(lastPrintedAt),
      'notes': serializer.toJson<String>(notes),
      'isVoid': serializer.toJson<bool>(isVoid),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Prescription copyWith({
    String? id,
    String? patientId,
    Value<String?> sessionId = const Value.absent(),
    DateTime? issuedDate,
    String? language,
    int? printCount,
    Value<DateTime?> lastPrintedAt = const Value.absent(),
    String? notes,
    bool? isVoid,
    DateTime? createdAt,
  }) => Prescription(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    issuedDate: issuedDate ?? this.issuedDate,
    language: language ?? this.language,
    printCount: printCount ?? this.printCount,
    lastPrintedAt: lastPrintedAt.present
        ? lastPrintedAt.value
        : this.lastPrintedAt,
    notes: notes ?? this.notes,
    isVoid: isVoid ?? this.isVoid,
    createdAt: createdAt ?? this.createdAt,
  );
  Prescription copyWithCompanion(PrescriptionsTableCompanion data) {
    return Prescription(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      issuedDate: data.issuedDate.present
          ? data.issuedDate.value
          : this.issuedDate,
      language: data.language.present ? data.language.value : this.language,
      printCount: data.printCount.present
          ? data.printCount.value
          : this.printCount,
      lastPrintedAt: data.lastPrintedAt.present
          ? data.lastPrintedAt.value
          : this.lastPrintedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      isVoid: data.isVoid.present ? data.isVoid.value : this.isVoid,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prescription(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('sessionId: $sessionId, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('language: $language, ')
          ..write('printCount: $printCount, ')
          ..write('lastPrintedAt: $lastPrintedAt, ')
          ..write('notes: $notes, ')
          ..write('isVoid: $isVoid, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    patientId,
    sessionId,
    issuedDate,
    language,
    printCount,
    lastPrintedAt,
    notes,
    isVoid,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prescription &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.sessionId == this.sessionId &&
          other.issuedDate == this.issuedDate &&
          other.language == this.language &&
          other.printCount == this.printCount &&
          other.lastPrintedAt == this.lastPrintedAt &&
          other.notes == this.notes &&
          other.isVoid == this.isVoid &&
          other.createdAt == this.createdAt);
}

class PrescriptionsTableCompanion extends UpdateCompanion<Prescription> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String?> sessionId;
  final Value<DateTime> issuedDate;
  final Value<String> language;
  final Value<int> printCount;
  final Value<DateTime?> lastPrintedAt;
  final Value<String> notes;
  final Value<bool> isVoid;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PrescriptionsTableCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.issuedDate = const Value.absent(),
    this.language = const Value.absent(),
    this.printCount = const Value.absent(),
    this.lastPrintedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.isVoid = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionsTableCompanion.insert({
    required String id,
    required String patientId,
    this.sessionId = const Value.absent(),
    required DateTime issuedDate,
    this.language = const Value.absent(),
    this.printCount = const Value.absent(),
    this.lastPrintedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.isVoid = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       issuedDate = Value(issuedDate);
  static Insertable<Prescription> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? sessionId,
    Expression<DateTime>? issuedDate,
    Expression<String>? language,
    Expression<int>? printCount,
    Expression<DateTime>? lastPrintedAt,
    Expression<String>? notes,
    Expression<bool>? isVoid,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (sessionId != null) 'session_id': sessionId,
      if (issuedDate != null) 'issued_date': issuedDate,
      if (language != null) 'language': language,
      if (printCount != null) 'print_count': printCount,
      if (lastPrintedAt != null) 'last_printed_at': lastPrintedAt,
      if (notes != null) 'notes': notes,
      if (isVoid != null) 'is_void': isVoid,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String?>? sessionId,
    Value<DateTime>? issuedDate,
    Value<String>? language,
    Value<int>? printCount,
    Value<DateTime?>? lastPrintedAt,
    Value<String>? notes,
    Value<bool>? isVoid,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PrescriptionsTableCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      sessionId: sessionId ?? this.sessionId,
      issuedDate: issuedDate ?? this.issuedDate,
      language: language ?? this.language,
      printCount: printCount ?? this.printCount,
      lastPrintedAt: lastPrintedAt ?? this.lastPrintedAt,
      notes: notes ?? this.notes,
      isVoid: isVoid ?? this.isVoid,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (issuedDate.present) {
      map['issued_date'] = Variable<DateTime>(issuedDate.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (printCount.present) {
      map['print_count'] = Variable<int>(printCount.value);
    }
    if (lastPrintedAt.present) {
      map['last_printed_at'] = Variable<DateTime>(lastPrintedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isVoid.present) {
      map['is_void'] = Variable<bool>(isVoid.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionsTableCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('sessionId: $sessionId, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('language: $language, ')
          ..write('printCount: $printCount, ')
          ..write('lastPrintedAt: $lastPrintedAt, ')
          ..write('notes: $notes, ')
          ..write('isVoid: $isVoid, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionItemsTableTable extends PrescriptionItemsTable
    with TableInfo<$PrescriptionItemsTableTable, PrescriptionItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prescriptionIdMeta = const VerificationMeta(
    'prescriptionId',
  );
  @override
  late final GeneratedColumn<String> prescriptionId = GeneratedColumn<String>(
    'prescription_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES prescriptions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandPreferenceMeta = const VerificationMeta(
    'brandPreference',
  );
  @override
  late final GeneratedColumn<String> brandPreference = GeneratedColumn<String>(
    'brand_preference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationDaysMeta = const VerificationMeta(
    'durationDays',
  );
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
    'duration_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<String> quantity = GeneratedColumn<String>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    prescriptionId,
    medicationId,
    brandPreference,
    dose,
    frequency,
    durationDays,
    quantity,
    instructions,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescription_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrescriptionItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
        _prescriptionIdMeta,
        prescriptionId.isAcceptableOrUnknown(
          data['prescription_id']!,
          _prescriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('brand_preference')) {
      context.handle(
        _brandPreferenceMeta,
        brandPreference.isAcceptableOrUnknown(
          data['brand_preference']!,
          _brandPreferenceMeta,
        ),
      );
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('duration_days')) {
      context.handle(
        _durationDaysMeta,
        durationDays.isAcceptableOrUnknown(
          data['duration_days']!,
          _durationDaysMeta,
        ),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrescriptionItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrescriptionItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      prescriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      brandPreference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_preference'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      durationDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_days'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quantity'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $PrescriptionItemsTableTable createAlias(String alias) {
    return $PrescriptionItemsTableTable(attachedDatabase, alias);
  }
}

class PrescriptionItem extends DataClass
    implements Insertable<PrescriptionItem> {
  final String id;
  final String prescriptionId;
  final String medicationId;
  final String brandPreference;
  final String dose;
  final String frequency;
  final int durationDays;
  final String quantity;
  final String instructions;
  final int sortOrder;
  const PrescriptionItem({
    required this.id,
    required this.prescriptionId,
    required this.medicationId,
    required this.brandPreference,
    required this.dose,
    required this.frequency,
    required this.durationDays,
    required this.quantity,
    required this.instructions,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['prescription_id'] = Variable<String>(prescriptionId);
    map['medication_id'] = Variable<String>(medicationId);
    map['brand_preference'] = Variable<String>(brandPreference);
    map['dose'] = Variable<String>(dose);
    map['frequency'] = Variable<String>(frequency);
    map['duration_days'] = Variable<int>(durationDays);
    map['quantity'] = Variable<String>(quantity);
    map['instructions'] = Variable<String>(instructions);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  PrescriptionItemsTableCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionItemsTableCompanion(
      id: Value(id),
      prescriptionId: Value(prescriptionId),
      medicationId: Value(medicationId),
      brandPreference: Value(brandPreference),
      dose: Value(dose),
      frequency: Value(frequency),
      durationDays: Value(durationDays),
      quantity: Value(quantity),
      instructions: Value(instructions),
      sortOrder: Value(sortOrder),
    );
  }

  factory PrescriptionItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrescriptionItem(
      id: serializer.fromJson<String>(json['id']),
      prescriptionId: serializer.fromJson<String>(json['prescriptionId']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      brandPreference: serializer.fromJson<String>(json['brandPreference']),
      dose: serializer.fromJson<String>(json['dose']),
      frequency: serializer.fromJson<String>(json['frequency']),
      durationDays: serializer.fromJson<int>(json['durationDays']),
      quantity: serializer.fromJson<String>(json['quantity']),
      instructions: serializer.fromJson<String>(json['instructions']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'prescriptionId': serializer.toJson<String>(prescriptionId),
      'medicationId': serializer.toJson<String>(medicationId),
      'brandPreference': serializer.toJson<String>(brandPreference),
      'dose': serializer.toJson<String>(dose),
      'frequency': serializer.toJson<String>(frequency),
      'durationDays': serializer.toJson<int>(durationDays),
      'quantity': serializer.toJson<String>(quantity),
      'instructions': serializer.toJson<String>(instructions),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  PrescriptionItem copyWith({
    String? id,
    String? prescriptionId,
    String? medicationId,
    String? brandPreference,
    String? dose,
    String? frequency,
    int? durationDays,
    String? quantity,
    String? instructions,
    int? sortOrder,
  }) => PrescriptionItem(
    id: id ?? this.id,
    prescriptionId: prescriptionId ?? this.prescriptionId,
    medicationId: medicationId ?? this.medicationId,
    brandPreference: brandPreference ?? this.brandPreference,
    dose: dose ?? this.dose,
    frequency: frequency ?? this.frequency,
    durationDays: durationDays ?? this.durationDays,
    quantity: quantity ?? this.quantity,
    instructions: instructions ?? this.instructions,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  PrescriptionItem copyWithCompanion(PrescriptionItemsTableCompanion data) {
    return PrescriptionItem(
      id: data.id.present ? data.id.value : this.id,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      brandPreference: data.brandPreference.present
          ? data.brandPreference.value
          : this.brandPreference,
      dose: data.dose.present ? data.dose.value : this.dose,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionItem(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('medicationId: $medicationId, ')
          ..write('brandPreference: $brandPreference, ')
          ..write('dose: $dose, ')
          ..write('frequency: $frequency, ')
          ..write('durationDays: $durationDays, ')
          ..write('quantity: $quantity, ')
          ..write('instructions: $instructions, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    prescriptionId,
    medicationId,
    brandPreference,
    dose,
    frequency,
    durationDays,
    quantity,
    instructions,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrescriptionItem &&
          other.id == this.id &&
          other.prescriptionId == this.prescriptionId &&
          other.medicationId == this.medicationId &&
          other.brandPreference == this.brandPreference &&
          other.dose == this.dose &&
          other.frequency == this.frequency &&
          other.durationDays == this.durationDays &&
          other.quantity == this.quantity &&
          other.instructions == this.instructions &&
          other.sortOrder == this.sortOrder);
}

class PrescriptionItemsTableCompanion
    extends UpdateCompanion<PrescriptionItem> {
  final Value<String> id;
  final Value<String> prescriptionId;
  final Value<String> medicationId;
  final Value<String> brandPreference;
  final Value<String> dose;
  final Value<String> frequency;
  final Value<int> durationDays;
  final Value<String> quantity;
  final Value<String> instructions;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const PrescriptionItemsTableCompanion({
    this.id = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.brandPreference = const Value.absent(),
    this.dose = const Value.absent(),
    this.frequency = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.quantity = const Value.absent(),
    this.instructions = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionItemsTableCompanion.insert({
    required String id,
    required String prescriptionId,
    required String medicationId,
    this.brandPreference = const Value.absent(),
    this.dose = const Value.absent(),
    this.frequency = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.quantity = const Value.absent(),
    this.instructions = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       prescriptionId = Value(prescriptionId),
       medicationId = Value(medicationId);
  static Insertable<PrescriptionItem> custom({
    Expression<String>? id,
    Expression<String>? prescriptionId,
    Expression<String>? medicationId,
    Expression<String>? brandPreference,
    Expression<String>? dose,
    Expression<String>? frequency,
    Expression<int>? durationDays,
    Expression<String>? quantity,
    Expression<String>? instructions,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (medicationId != null) 'medication_id': medicationId,
      if (brandPreference != null) 'brand_preference': brandPreference,
      if (dose != null) 'dose': dose,
      if (frequency != null) 'frequency': frequency,
      if (durationDays != null) 'duration_days': durationDays,
      if (quantity != null) 'quantity': quantity,
      if (instructions != null) 'instructions': instructions,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionItemsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? prescriptionId,
    Value<String>? medicationId,
    Value<String>? brandPreference,
    Value<String>? dose,
    Value<String>? frequency,
    Value<int>? durationDays,
    Value<String>? quantity,
    Value<String>? instructions,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return PrescriptionItemsTableCompanion(
      id: id ?? this.id,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      medicationId: medicationId ?? this.medicationId,
      brandPreference: brandPreference ?? this.brandPreference,
      dose: dose ?? this.dose,
      frequency: frequency ?? this.frequency,
      durationDays: durationDays ?? this.durationDays,
      quantity: quantity ?? this.quantity,
      instructions: instructions ?? this.instructions,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<String>(prescriptionId.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (brandPreference.present) {
      map['brand_preference'] = Variable<String>(brandPreference.value);
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<String>(quantity.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('medicationId: $medicationId, ')
          ..write('brandPreference: $brandPreference, ')
          ..write('dose: $dose, ')
          ..write('frequency: $frequency, ')
          ..write('durationDays: $durationDays, ')
          ..write('quantity: $quantity, ')
          ..write('instructions: $instructions, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationHistoryTableTable extends MedicationHistoryTable
    with TableInfo<$MedicationHistoryTableTable, MedicationHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medications (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxDoseReachedMeta = const VerificationMeta(
    'maxDoseReached',
  );
  @override
  late final GeneratedColumn<String> maxDoseReached = GeneratedColumn<String>(
    'max_dose_reached',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _reasonForStoppingMeta = const VerificationMeta(
    'reasonForStopping',
  );
  @override
  late final GeneratedColumn<String> reasonForStopping =
      GeneratedColumn<String>(
        'reason_for_stopping',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _sideEffectsNotedMeta = const VerificationMeta(
    'sideEffectsNoted',
  );
  @override
  late final GeneratedColumn<String> sideEffectsNoted = GeneratedColumn<String>(
    'side_effects_noted',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _responseRatingMeta = const VerificationMeta(
    'responseRating',
  );
  @override
  late final GeneratedColumn<int> responseRating = GeneratedColumn<int>(
    'response_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedPrescriptionIdMeta =
      const VerificationMeta('linkedPrescriptionId');
  @override
  late final GeneratedColumn<String> linkedPrescriptionId =
      GeneratedColumn<String>(
        'linked_prescription_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES prescriptions (id) ON DELETE SET NULL',
        ),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    medicationId,
    startDate,
    endDate,
    maxDoseReached,
    reasonForStopping,
    sideEffectsNoted,
    responseRating,
    linkedPrescriptionId,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationHistory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('max_dose_reached')) {
      context.handle(
        _maxDoseReachedMeta,
        maxDoseReached.isAcceptableOrUnknown(
          data['max_dose_reached']!,
          _maxDoseReachedMeta,
        ),
      );
    }
    if (data.containsKey('reason_for_stopping')) {
      context.handle(
        _reasonForStoppingMeta,
        reasonForStopping.isAcceptableOrUnknown(
          data['reason_for_stopping']!,
          _reasonForStoppingMeta,
        ),
      );
    }
    if (data.containsKey('side_effects_noted')) {
      context.handle(
        _sideEffectsNotedMeta,
        sideEffectsNoted.isAcceptableOrUnknown(
          data['side_effects_noted']!,
          _sideEffectsNotedMeta,
        ),
      );
    }
    if (data.containsKey('response_rating')) {
      context.handle(
        _responseRatingMeta,
        responseRating.isAcceptableOrUnknown(
          data['response_rating']!,
          _responseRatingMeta,
        ),
      );
    }
    if (data.containsKey('linked_prescription_id')) {
      context.handle(
        _linkedPrescriptionIdMeta,
        linkedPrescriptionId.isAcceptableOrUnknown(
          data['linked_prescription_id']!,
          _linkedPrescriptionIdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationHistory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      maxDoseReached: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}max_dose_reached'],
      )!,
      reasonForStopping: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason_for_stopping'],
      )!,
      sideEffectsNoted: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side_effects_noted'],
      )!,
      responseRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_rating'],
      ),
      linkedPrescriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_prescription_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $MedicationHistoryTableTable createAlias(String alias) {
    return $MedicationHistoryTableTable(attachedDatabase, alias);
  }
}

class MedicationHistory extends DataClass
    implements Insertable<MedicationHistory> {
  final String id;
  final String patientId;
  final String medicationId;
  final DateTime startDate;
  final DateTime? endDate;
  final String maxDoseReached;
  final String reasonForStopping;
  final String sideEffectsNoted;
  final int? responseRating;
  final String? linkedPrescriptionId;
  final String notes;
  const MedicationHistory({
    required this.id,
    required this.patientId,
    required this.medicationId,
    required this.startDate,
    this.endDate,
    required this.maxDoseReached,
    required this.reasonForStopping,
    required this.sideEffectsNoted,
    this.responseRating,
    this.linkedPrescriptionId,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['medication_id'] = Variable<String>(medicationId);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['max_dose_reached'] = Variable<String>(maxDoseReached);
    map['reason_for_stopping'] = Variable<String>(reasonForStopping);
    map['side_effects_noted'] = Variable<String>(sideEffectsNoted);
    if (!nullToAbsent || responseRating != null) {
      map['response_rating'] = Variable<int>(responseRating);
    }
    if (!nullToAbsent || linkedPrescriptionId != null) {
      map['linked_prescription_id'] = Variable<String>(linkedPrescriptionId);
    }
    map['notes'] = Variable<String>(notes);
    return map;
  }

  MedicationHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return MedicationHistoryTableCompanion(
      id: Value(id),
      patientId: Value(patientId),
      medicationId: Value(medicationId),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      maxDoseReached: Value(maxDoseReached),
      reasonForStopping: Value(reasonForStopping),
      sideEffectsNoted: Value(sideEffectsNoted),
      responseRating: responseRating == null && nullToAbsent
          ? const Value.absent()
          : Value(responseRating),
      linkedPrescriptionId: linkedPrescriptionId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedPrescriptionId),
      notes: Value(notes),
    );
  }

  factory MedicationHistory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationHistory(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      maxDoseReached: serializer.fromJson<String>(json['maxDoseReached']),
      reasonForStopping: serializer.fromJson<String>(json['reasonForStopping']),
      sideEffectsNoted: serializer.fromJson<String>(json['sideEffectsNoted']),
      responseRating: serializer.fromJson<int?>(json['responseRating']),
      linkedPrescriptionId: serializer.fromJson<String?>(
        json['linkedPrescriptionId'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'medicationId': serializer.toJson<String>(medicationId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'maxDoseReached': serializer.toJson<String>(maxDoseReached),
      'reasonForStopping': serializer.toJson<String>(reasonForStopping),
      'sideEffectsNoted': serializer.toJson<String>(sideEffectsNoted),
      'responseRating': serializer.toJson<int?>(responseRating),
      'linkedPrescriptionId': serializer.toJson<String?>(linkedPrescriptionId),
      'notes': serializer.toJson<String>(notes),
    };
  }

  MedicationHistory copyWith({
    String? id,
    String? patientId,
    String? medicationId,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? maxDoseReached,
    String? reasonForStopping,
    String? sideEffectsNoted,
    Value<int?> responseRating = const Value.absent(),
    Value<String?> linkedPrescriptionId = const Value.absent(),
    String? notes,
  }) => MedicationHistory(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    medicationId: medicationId ?? this.medicationId,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    maxDoseReached: maxDoseReached ?? this.maxDoseReached,
    reasonForStopping: reasonForStopping ?? this.reasonForStopping,
    sideEffectsNoted: sideEffectsNoted ?? this.sideEffectsNoted,
    responseRating: responseRating.present
        ? responseRating.value
        : this.responseRating,
    linkedPrescriptionId: linkedPrescriptionId.present
        ? linkedPrescriptionId.value
        : this.linkedPrescriptionId,
    notes: notes ?? this.notes,
  );
  MedicationHistory copyWithCompanion(MedicationHistoryTableCompanion data) {
    return MedicationHistory(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      maxDoseReached: data.maxDoseReached.present
          ? data.maxDoseReached.value
          : this.maxDoseReached,
      reasonForStopping: data.reasonForStopping.present
          ? data.reasonForStopping.value
          : this.reasonForStopping,
      sideEffectsNoted: data.sideEffectsNoted.present
          ? data.sideEffectsNoted.value
          : this.sideEffectsNoted,
      responseRating: data.responseRating.present
          ? data.responseRating.value
          : this.responseRating,
      linkedPrescriptionId: data.linkedPrescriptionId.present
          ? data.linkedPrescriptionId.value
          : this.linkedPrescriptionId,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationHistory(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('medicationId: $medicationId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('maxDoseReached: $maxDoseReached, ')
          ..write('reasonForStopping: $reasonForStopping, ')
          ..write('sideEffectsNoted: $sideEffectsNoted, ')
          ..write('responseRating: $responseRating, ')
          ..write('linkedPrescriptionId: $linkedPrescriptionId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    patientId,
    medicationId,
    startDate,
    endDate,
    maxDoseReached,
    reasonForStopping,
    sideEffectsNoted,
    responseRating,
    linkedPrescriptionId,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationHistory &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.medicationId == this.medicationId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.maxDoseReached == this.maxDoseReached &&
          other.reasonForStopping == this.reasonForStopping &&
          other.sideEffectsNoted == this.sideEffectsNoted &&
          other.responseRating == this.responseRating &&
          other.linkedPrescriptionId == this.linkedPrescriptionId &&
          other.notes == this.notes);
}

class MedicationHistoryTableCompanion
    extends UpdateCompanion<MedicationHistory> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> medicationId;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> maxDoseReached;
  final Value<String> reasonForStopping;
  final Value<String> sideEffectsNoted;
  final Value<int?> responseRating;
  final Value<String?> linkedPrescriptionId;
  final Value<String> notes;
  final Value<int> rowid;
  const MedicationHistoryTableCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.maxDoseReached = const Value.absent(),
    this.reasonForStopping = const Value.absent(),
    this.sideEffectsNoted = const Value.absent(),
    this.responseRating = const Value.absent(),
    this.linkedPrescriptionId = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationHistoryTableCompanion.insert({
    required String id,
    required String patientId,
    required String medicationId,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.maxDoseReached = const Value.absent(),
    this.reasonForStopping = const Value.absent(),
    this.sideEffectsNoted = const Value.absent(),
    this.responseRating = const Value.absent(),
    this.linkedPrescriptionId = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       medicationId = Value(medicationId),
       startDate = Value(startDate);
  static Insertable<MedicationHistory> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? medicationId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? maxDoseReached,
    Expression<String>? reasonForStopping,
    Expression<String>? sideEffectsNoted,
    Expression<int>? responseRating,
    Expression<String>? linkedPrescriptionId,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (medicationId != null) 'medication_id': medicationId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (maxDoseReached != null) 'max_dose_reached': maxDoseReached,
      if (reasonForStopping != null) 'reason_for_stopping': reasonForStopping,
      if (sideEffectsNoted != null) 'side_effects_noted': sideEffectsNoted,
      if (responseRating != null) 'response_rating': responseRating,
      if (linkedPrescriptionId != null)
        'linked_prescription_id': linkedPrescriptionId,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? medicationId,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? maxDoseReached,
    Value<String>? reasonForStopping,
    Value<String>? sideEffectsNoted,
    Value<int?>? responseRating,
    Value<String?>? linkedPrescriptionId,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return MedicationHistoryTableCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      medicationId: medicationId ?? this.medicationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      maxDoseReached: maxDoseReached ?? this.maxDoseReached,
      reasonForStopping: reasonForStopping ?? this.reasonForStopping,
      sideEffectsNoted: sideEffectsNoted ?? this.sideEffectsNoted,
      responseRating: responseRating ?? this.responseRating,
      linkedPrescriptionId: linkedPrescriptionId ?? this.linkedPrescriptionId,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (maxDoseReached.present) {
      map['max_dose_reached'] = Variable<String>(maxDoseReached.value);
    }
    if (reasonForStopping.present) {
      map['reason_for_stopping'] = Variable<String>(reasonForStopping.value);
    }
    if (sideEffectsNoted.present) {
      map['side_effects_noted'] = Variable<String>(sideEffectsNoted.value);
    }
    if (responseRating.present) {
      map['response_rating'] = Variable<int>(responseRating.value);
    }
    if (linkedPrescriptionId.present) {
      map['linked_prescription_id'] = Variable<String>(
        linkedPrescriptionId.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('medicationId: $medicationId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('maxDoseReached: $maxDoseReached, ')
          ..write('reasonForStopping: $reasonForStopping, ')
          ..write('sideEffectsNoted: $sideEffectsNoted, ')
          ..write('responseRating: $responseRating, ')
          ..write('linkedPrescriptionId: $linkedPrescriptionId, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DoctorProfileTableTable doctorProfileTable =
      $DoctorProfileTableTable(this);
  late final $PatientsTableTable patientsTable = $PatientsTableTable(this);
  late final $SessionsTableTable sessionsTable = $SessionsTableTable(this);
  late final $MedicationsTableTable medicationsTable = $MedicationsTableTable(
    this,
  );
  late final $PrescriptionsTableTable prescriptionsTable =
      $PrescriptionsTableTable(this);
  late final $PrescriptionItemsTableTable prescriptionItemsTable =
      $PrescriptionItemsTableTable(this);
  late final $MedicationHistoryTableTable medicationHistoryTable =
      $MedicationHistoryTableTable(this);
  late final DoctorDao doctorDao = DoctorDao(this as AppDatabase);
  late final PatientsDao patientsDao = PatientsDao(this as AppDatabase);
  late final SessionsDao sessionsDao = SessionsDao(this as AppDatabase);
  late final MedicationsDao medicationsDao = MedicationsDao(
    this as AppDatabase,
  );
  late final PrescriptionsDao prescriptionsDao = PrescriptionsDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    doctorProfileTable,
    patientsTable,
    sessionsTable,
    medicationsTable,
    prescriptionsTable,
    prescriptionItemsTable,
    medicationHistoryTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'patients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'patients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prescriptions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prescriptions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'prescriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prescription_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'patients',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'medications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'prescriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_history', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$DoctorProfileTableTableCreateCompanionBuilder =
    DoctorProfileTableCompanion Function({
      Value<int> id,
      Value<String> fullName,
      Value<String> slmcRegistrationNo,
      Value<String> qualifications,
      Value<String> clinicName,
      Value<String> clinicAddress,
      Value<String> clinicPhone,
      Value<String?> signatureImagePath,
      Value<String> prescriptionFooter,
      Value<String> defaultLanguage,
    });
typedef $$DoctorProfileTableTableUpdateCompanionBuilder =
    DoctorProfileTableCompanion Function({
      Value<int> id,
      Value<String> fullName,
      Value<String> slmcRegistrationNo,
      Value<String> qualifications,
      Value<String> clinicName,
      Value<String> clinicAddress,
      Value<String> clinicPhone,
      Value<String?> signatureImagePath,
      Value<String> prescriptionFooter,
      Value<String> defaultLanguage,
    });

class $$DoctorProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorProfileTableTable> {
  $$DoctorProfileTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slmcRegistrationNo => $composableBuilder(
    column: $table.slmcRegistrationNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qualifications => $composableBuilder(
    column: $table.qualifications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicAddress => $composableBuilder(
    column: $table.clinicAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicPhone => $composableBuilder(
    column: $table.clinicPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureImagePath => $composableBuilder(
    column: $table.signatureImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionFooter => $composableBuilder(
    column: $table.prescriptionFooter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultLanguage => $composableBuilder(
    column: $table.defaultLanguage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoctorProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorProfileTableTable> {
  $$DoctorProfileTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slmcRegistrationNo => $composableBuilder(
    column: $table.slmcRegistrationNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qualifications => $composableBuilder(
    column: $table.qualifications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicAddress => $composableBuilder(
    column: $table.clinicAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicPhone => $composableBuilder(
    column: $table.clinicPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureImagePath => $composableBuilder(
    column: $table.signatureImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionFooter => $composableBuilder(
    column: $table.prescriptionFooter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultLanguage => $composableBuilder(
    column: $table.defaultLanguage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoctorProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorProfileTableTable> {
  $$DoctorProfileTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get slmcRegistrationNo => $composableBuilder(
    column: $table.slmcRegistrationNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qualifications => $composableBuilder(
    column: $table.qualifications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicAddress => $composableBuilder(
    column: $table.clinicAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicPhone => $composableBuilder(
    column: $table.clinicPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signatureImagePath => $composableBuilder(
    column: $table.signatureImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prescriptionFooter => $composableBuilder(
    column: $table.prescriptionFooter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultLanguage => $composableBuilder(
    column: $table.defaultLanguage,
    builder: (column) => column,
  );
}

class $$DoctorProfileTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoctorProfileTableTable,
          DoctorProfile,
          $$DoctorProfileTableTableFilterComposer,
          $$DoctorProfileTableTableOrderingComposer,
          $$DoctorProfileTableTableAnnotationComposer,
          $$DoctorProfileTableTableCreateCompanionBuilder,
          $$DoctorProfileTableTableUpdateCompanionBuilder,
          (
            DoctorProfile,
            BaseReferences<
              _$AppDatabase,
              $DoctorProfileTableTable,
              DoctorProfile
            >,
          ),
          DoctorProfile,
          PrefetchHooks Function()
        > {
  $$DoctorProfileTableTableTableManager(
    _$AppDatabase db,
    $DoctorProfileTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorProfileTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> slmcRegistrationNo = const Value.absent(),
                Value<String> qualifications = const Value.absent(),
                Value<String> clinicName = const Value.absent(),
                Value<String> clinicAddress = const Value.absent(),
                Value<String> clinicPhone = const Value.absent(),
                Value<String?> signatureImagePath = const Value.absent(),
                Value<String> prescriptionFooter = const Value.absent(),
                Value<String> defaultLanguage = const Value.absent(),
              }) => DoctorProfileTableCompanion(
                id: id,
                fullName: fullName,
                slmcRegistrationNo: slmcRegistrationNo,
                qualifications: qualifications,
                clinicName: clinicName,
                clinicAddress: clinicAddress,
                clinicPhone: clinicPhone,
                signatureImagePath: signatureImagePath,
                prescriptionFooter: prescriptionFooter,
                defaultLanguage: defaultLanguage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> slmcRegistrationNo = const Value.absent(),
                Value<String> qualifications = const Value.absent(),
                Value<String> clinicName = const Value.absent(),
                Value<String> clinicAddress = const Value.absent(),
                Value<String> clinicPhone = const Value.absent(),
                Value<String?> signatureImagePath = const Value.absent(),
                Value<String> prescriptionFooter = const Value.absent(),
                Value<String> defaultLanguage = const Value.absent(),
              }) => DoctorProfileTableCompanion.insert(
                id: id,
                fullName: fullName,
                slmcRegistrationNo: slmcRegistrationNo,
                qualifications: qualifications,
                clinicName: clinicName,
                clinicAddress: clinicAddress,
                clinicPhone: clinicPhone,
                signatureImagePath: signatureImagePath,
                prescriptionFooter: prescriptionFooter,
                defaultLanguage: defaultLanguage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoctorProfileTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoctorProfileTableTable,
      DoctorProfile,
      $$DoctorProfileTableTableFilterComposer,
      $$DoctorProfileTableTableOrderingComposer,
      $$DoctorProfileTableTableAnnotationComposer,
      $$DoctorProfileTableTableCreateCompanionBuilder,
      $$DoctorProfileTableTableUpdateCompanionBuilder,
      (
        DoctorProfile,
        BaseReferences<_$AppDatabase, $DoctorProfileTableTable, DoctorProfile>,
      ),
      DoctorProfile,
      PrefetchHooks Function()
    >;
typedef $$PatientsTableTableCreateCompanionBuilder =
    PatientsTableCompanion Function({
      required String id,
      Value<String> displayId,
      required String fullName,
      Value<DateTime?> dateOfBirth,
      Value<String?> gender,
      Value<String?> nicOrPassport,
      Value<String> phone,
      Value<String> address,
      Value<String> emergencyContactName,
      Value<String> emergencyContactPhone,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isArchived,
      Value<int> rowid,
    });
typedef $$PatientsTableTableUpdateCompanionBuilder =
    PatientsTableCompanion Function({
      Value<String> id,
      Value<String> displayId,
      Value<String> fullName,
      Value<DateTime?> dateOfBirth,
      Value<String?> gender,
      Value<String?> nicOrPassport,
      Value<String> phone,
      Value<String> address,
      Value<String> emergencyContactName,
      Value<String> emergencyContactPhone,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isArchived,
      Value<int> rowid,
    });

final class $$PatientsTableTableReferences
    extends BaseReferences<_$AppDatabase, $PatientsTableTable, Patient> {
  $$PatientsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SessionsTableTable, List<Session>>
  _sessionsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessionsTable,
    aliasName: $_aliasNameGenerator(
      db.patientsTable.id,
      db.sessionsTable.patientId,
    ),
  );

  $$SessionsTableTableProcessedTableManager get sessionsTableRefs {
    final manager = $$SessionsTableTableTableManager(
      $_db,
      $_db.sessionsTable,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PrescriptionsTableTable, List<Prescription>>
  _prescriptionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.prescriptionsTable,
        aliasName: $_aliasNameGenerator(
          db.patientsTable.id,
          db.prescriptionsTable.patientId,
        ),
      );

  $$PrescriptionsTableTableProcessedTableManager get prescriptionsTableRefs {
    final manager = $$PrescriptionsTableTableTableManager(
      $_db,
      $_db.prescriptionsTable,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _prescriptionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicationHistoryTableTable,
    List<MedicationHistory>
  >
  _medicationHistoryTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationHistoryTable,
        aliasName: $_aliasNameGenerator(
          db.patientsTable.id,
          db.medicationHistoryTable.patientId,
        ),
      );

  $$MedicationHistoryTableTableProcessedTableManager
  get medicationHistoryTableRefs {
    final manager = $$MedicationHistoryTableTableTableManager(
      $_db,
      $_db.medicationHistoryTable,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationHistoryTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PatientsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayId => $composableBuilder(
    column: $table.displayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nicOrPassport => $composableBuilder(
    column: $table.nicOrPassport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsTableRefs(
    Expression<bool> Function($$SessionsTableTableFilterComposer f) f,
  ) {
    final $$SessionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableFilterComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> prescriptionsTableRefs(
    Expression<bool> Function($$PrescriptionsTableTableFilterComposer f) f,
  ) {
    final $$PrescriptionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableFilterComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicationHistoryTableRefs(
    Expression<bool> Function($$MedicationHistoryTableTableFilterComposer f) f,
  ) {
    final $$MedicationHistoryTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableFilterComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PatientsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayId => $composableBuilder(
    column: $table.displayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nicOrPassport => $composableBuilder(
    column: $table.nicOrPassport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientsTableTable> {
  $$PatientsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayId =>
      $composableBuilder(column: $table.displayId, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get nicOrPassport => $composableBuilder(
    column: $table.nicOrPassport,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  Expression<T> sessionsTableRefs<T extends Object>(
    Expression<T> Function($$SessionsTableTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> prescriptionsTableRefs<T extends Object>(
    Expression<T> Function($$PrescriptionsTableTableAnnotationComposer a) f,
  ) {
    final $$PrescriptionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.prescriptionsTable,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.prescriptionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> medicationHistoryTableRefs<T extends Object>(
    Expression<T> Function($$MedicationHistoryTableTableAnnotationComposer a) f,
  ) {
    final $$MedicationHistoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PatientsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PatientsTableTable,
          Patient,
          $$PatientsTableTableFilterComposer,
          $$PatientsTableTableOrderingComposer,
          $$PatientsTableTableAnnotationComposer,
          $$PatientsTableTableCreateCompanionBuilder,
          $$PatientsTableTableUpdateCompanionBuilder,
          (Patient, $$PatientsTableTableReferences),
          Patient,
          PrefetchHooks Function({
            bool sessionsTableRefs,
            bool prescriptionsTableRefs,
            bool medicationHistoryTableRefs,
          })
        > {
  $$PatientsTableTableTableManager(_$AppDatabase db, $PatientsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayId = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> nicOrPassport = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> emergencyContactName = const Value.absent(),
                Value<String> emergencyContactPhone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientsTableCompanion(
                id: id,
                displayId: displayId,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                gender: gender,
                nicOrPassport: nicOrPassport,
                phone: phone,
                address: address,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isArchived: isArchived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> displayId = const Value.absent(),
                required String fullName,
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> nicOrPassport = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> emergencyContactName = const Value.absent(),
                Value<String> emergencyContactPhone = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientsTableCompanion.insert(
                id: id,
                displayId: displayId,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                gender: gender,
                nicOrPassport: nicOrPassport,
                phone: phone,
                address: address,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isArchived: isArchived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PatientsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionsTableRefs = false,
                prescriptionsTableRefs = false,
                medicationHistoryTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionsTableRefs) db.sessionsTable,
                    if (prescriptionsTableRefs) db.prescriptionsTable,
                    if (medicationHistoryTableRefs) db.medicationHistoryTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionsTableRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTableTable,
                          Session
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableTableReferences
                              ._sessionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (prescriptionsTableRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTableTable,
                          Prescription
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableTableReferences
                              ._prescriptionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).prescriptionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (medicationHistoryTableRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTableTable,
                          MedicationHistory
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableTableReferences
                              ._medicationHistoryTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationHistoryTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PatientsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PatientsTableTable,
      Patient,
      $$PatientsTableTableFilterComposer,
      $$PatientsTableTableOrderingComposer,
      $$PatientsTableTableAnnotationComposer,
      $$PatientsTableTableCreateCompanionBuilder,
      $$PatientsTableTableUpdateCompanionBuilder,
      (Patient, $$PatientsTableTableReferences),
      Patient,
      PrefetchHooks Function({
        bool sessionsTableRefs,
        bool prescriptionsTableRefs,
        bool medicationHistoryTableRefs,
      })
    >;
typedef $$SessionsTableTableCreateCompanionBuilder =
    SessionsTableCompanion Function({
      required String id,
      required String patientId,
      required DateTime sessionDate,
      Value<String> sessionType,
      Value<String> chiefComplaint,
      Value<String> historyOfPresentingIllness,
      Value<String> pastPsychiatricHistory,
      Value<String> mentalStateExam,
      Value<String> diagnoses,
      Value<String> plan,
      Value<String> riskAssessment,
      Value<String> privateNotes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SessionsTableTableUpdateCompanionBuilder =
    SessionsTableCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<DateTime> sessionDate,
      Value<String> sessionType,
      Value<String> chiefComplaint,
      Value<String> historyOfPresentingIllness,
      Value<String> pastPsychiatricHistory,
      Value<String> mentalStateExam,
      Value<String> diagnoses,
      Value<String> plan,
      Value<String> riskAssessment,
      Value<String> privateNotes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SessionsTableTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTableTable, Session> {
  $$SessionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias(
        $_aliasNameGenerator(db.sessionsTable.patientId, db.patientsTable.id),
      );

  $$PatientsTableTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableTableManager(
      $_db,
      $_db.patientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PrescriptionsTableTable, List<Prescription>>
  _prescriptionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.prescriptionsTable,
        aliasName: $_aliasNameGenerator(
          db.sessionsTable.id,
          db.prescriptionsTable.sessionId,
        ),
      );

  $$PrescriptionsTableTableProcessedTableManager get prescriptionsTableRefs {
    final manager = $$PrescriptionsTableTableTableManager(
      $_db,
      $_db.prescriptionsTable,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _prescriptionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get historyOfPresentingIllness => $composableBuilder(
    column: $table.historyOfPresentingIllness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pastPsychiatricHistory => $composableBuilder(
    column: $table.pastPsychiatricHistory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mentalStateExam => $composableBuilder(
    column: $table.mentalStateExam,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diagnoses => $composableBuilder(
    column: $table.diagnoses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plan => $composableBuilder(
    column: $table.plan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riskAssessment => $composableBuilder(
    column: $table.riskAssessment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get privateNotes => $composableBuilder(
    column: $table.privateNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableFilterComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> prescriptionsTableRefs(
    Expression<bool> Function($$PrescriptionsTableTableFilterComposer f) f,
  ) {
    final $$PrescriptionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableFilterComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get historyOfPresentingIllness => $composableBuilder(
    column: $table.historyOfPresentingIllness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pastPsychiatricHistory => $composableBuilder(
    column: $table.pastPsychiatricHistory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentalStateExam => $composableBuilder(
    column: $table.mentalStateExam,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diagnoses => $composableBuilder(
    column: $table.diagnoses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plan => $composableBuilder(
    column: $table.plan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riskAssessment => $composableBuilder(
    column: $table.riskAssessment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get privateNotes => $composableBuilder(
    column: $table.privateNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTableTable> {
  $$SessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get historyOfPresentingIllness => $composableBuilder(
    column: $table.historyOfPresentingIllness,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pastPsychiatricHistory => $composableBuilder(
    column: $table.pastPsychiatricHistory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mentalStateExam => $composableBuilder(
    column: $table.mentalStateExam,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diagnoses =>
      $composableBuilder(column: $table.diagnoses, builder: (column) => column);

  GeneratedColumn<String> get plan =>
      $composableBuilder(column: $table.plan, builder: (column) => column);

  GeneratedColumn<String> get riskAssessment => $composableBuilder(
    column: $table.riskAssessment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get privateNotes => $composableBuilder(
    column: $table.privateNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> prescriptionsTableRefs<T extends Object>(
    Expression<T> Function($$PrescriptionsTableTableAnnotationComposer a) f,
  ) {
    final $$PrescriptionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.prescriptionsTable,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.prescriptionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTableTable,
          Session,
          $$SessionsTableTableFilterComposer,
          $$SessionsTableTableOrderingComposer,
          $$SessionsTableTableAnnotationComposer,
          $$SessionsTableTableCreateCompanionBuilder,
          $$SessionsTableTableUpdateCompanionBuilder,
          (Session, $$SessionsTableTableReferences),
          Session,
          PrefetchHooks Function({bool patientId, bool prescriptionsTableRefs})
        > {
  $$SessionsTableTableTableManager(_$AppDatabase db, $SessionsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<DateTime> sessionDate = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<String> chiefComplaint = const Value.absent(),
                Value<String> historyOfPresentingIllness = const Value.absent(),
                Value<String> pastPsychiatricHistory = const Value.absent(),
                Value<String> mentalStateExam = const Value.absent(),
                Value<String> diagnoses = const Value.absent(),
                Value<String> plan = const Value.absent(),
                Value<String> riskAssessment = const Value.absent(),
                Value<String> privateNotes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsTableCompanion(
                id: id,
                patientId: patientId,
                sessionDate: sessionDate,
                sessionType: sessionType,
                chiefComplaint: chiefComplaint,
                historyOfPresentingIllness: historyOfPresentingIllness,
                pastPsychiatricHistory: pastPsychiatricHistory,
                mentalStateExam: mentalStateExam,
                diagnoses: diagnoses,
                plan: plan,
                riskAssessment: riskAssessment,
                privateNotes: privateNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required DateTime sessionDate,
                Value<String> sessionType = const Value.absent(),
                Value<String> chiefComplaint = const Value.absent(),
                Value<String> historyOfPresentingIllness = const Value.absent(),
                Value<String> pastPsychiatricHistory = const Value.absent(),
                Value<String> mentalStateExam = const Value.absent(),
                Value<String> diagnoses = const Value.absent(),
                Value<String> plan = const Value.absent(),
                Value<String> riskAssessment = const Value.absent(),
                Value<String> privateNotes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsTableCompanion.insert(
                id: id,
                patientId: patientId,
                sessionDate: sessionDate,
                sessionType: sessionType,
                chiefComplaint: chiefComplaint,
                historyOfPresentingIllness: historyOfPresentingIllness,
                pastPsychiatricHistory: pastPsychiatricHistory,
                mentalStateExam: mentalStateExam,
                diagnoses: diagnoses,
                plan: plan,
                riskAssessment: riskAssessment,
                privateNotes: privateNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, prescriptionsTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (prescriptionsTableRefs) db.prescriptionsTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$SessionsTableTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$SessionsTableTableReferences
                                            ._patientIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (prescriptionsTableRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTableTable,
                          Prescription
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableTableReferences
                              ._prescriptionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).prescriptionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTableTable,
      Session,
      $$SessionsTableTableFilterComposer,
      $$SessionsTableTableOrderingComposer,
      $$SessionsTableTableAnnotationComposer,
      $$SessionsTableTableCreateCompanionBuilder,
      $$SessionsTableTableUpdateCompanionBuilder,
      (Session, $$SessionsTableTableReferences),
      Session,
      PrefetchHooks Function({bool patientId, bool prescriptionsTableRefs})
    >;
typedef $$MedicationsTableTableCreateCompanionBuilder =
    MedicationsTableCompanion Function({
      required String id,
      required String genericName,
      Value<String> localBrandNames,
      Value<String> drugClass,
      Value<String> typicalDoseRange,
      Value<String> commonFrequencies,
      Value<bool> isControlled,
      Value<bool> isCustom,
      Value<int> rowid,
    });
typedef $$MedicationsTableTableUpdateCompanionBuilder =
    MedicationsTableCompanion Function({
      Value<String> id,
      Value<String> genericName,
      Value<String> localBrandNames,
      Value<String> drugClass,
      Value<String> typicalDoseRange,
      Value<String> commonFrequencies,
      Value<bool> isControlled,
      Value<bool> isCustom,
      Value<int> rowid,
    });

final class $$MedicationsTableTableReferences
    extends BaseReferences<_$AppDatabase, $MedicationsTableTable, Medication> {
  $$MedicationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $MedicationHistoryTableTable,
    List<MedicationHistory>
  >
  _medicationHistoryTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationHistoryTable,
        aliasName: $_aliasNameGenerator(
          db.medicationsTable.id,
          db.medicationHistoryTable.medicationId,
        ),
      );

  $$MedicationHistoryTableTableProcessedTableManager
  get medicationHistoryTableRefs {
    final manager = $$MedicationHistoryTableTableTableManager(
      $_db,
      $_db.medicationHistoryTable,
    ).filter((f) => f.medicationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationHistoryTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTableTable> {
  $$MedicationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localBrandNames => $composableBuilder(
    column: $table.localBrandNames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drugClass => $composableBuilder(
    column: $table.drugClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typicalDoseRange => $composableBuilder(
    column: $table.typicalDoseRange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commonFrequencies => $composableBuilder(
    column: $table.commonFrequencies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isControlled => $composableBuilder(
    column: $table.isControlled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> medicationHistoryTableRefs(
    Expression<bool> Function($$MedicationHistoryTableTableFilterComposer f) f,
  ) {
    final $$MedicationHistoryTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.medicationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableFilterComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTableTable> {
  $$MedicationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localBrandNames => $composableBuilder(
    column: $table.localBrandNames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drugClass => $composableBuilder(
    column: $table.drugClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typicalDoseRange => $composableBuilder(
    column: $table.typicalDoseRange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commonFrequencies => $composableBuilder(
    column: $table.commonFrequencies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isControlled => $composableBuilder(
    column: $table.isControlled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTableTable> {
  $$MedicationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localBrandNames => $composableBuilder(
    column: $table.localBrandNames,
    builder: (column) => column,
  );

  GeneratedColumn<String> get drugClass =>
      $composableBuilder(column: $table.drugClass, builder: (column) => column);

  GeneratedColumn<String> get typicalDoseRange => $composableBuilder(
    column: $table.typicalDoseRange,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commonFrequencies => $composableBuilder(
    column: $table.commonFrequencies,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isControlled => $composableBuilder(
    column: $table.isControlled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  Expression<T> medicationHistoryTableRefs<T extends Object>(
    Expression<T> Function($$MedicationHistoryTableTableAnnotationComposer a) f,
  ) {
    final $$MedicationHistoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.medicationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTableTable,
          Medication,
          $$MedicationsTableTableFilterComposer,
          $$MedicationsTableTableOrderingComposer,
          $$MedicationsTableTableAnnotationComposer,
          $$MedicationsTableTableCreateCompanionBuilder,
          $$MedicationsTableTableUpdateCompanionBuilder,
          (Medication, $$MedicationsTableTableReferences),
          Medication,
          PrefetchHooks Function({bool medicationHistoryTableRefs})
        > {
  $$MedicationsTableTableTableManager(
    _$AppDatabase db,
    $MedicationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> genericName = const Value.absent(),
                Value<String> localBrandNames = const Value.absent(),
                Value<String> drugClass = const Value.absent(),
                Value<String> typicalDoseRange = const Value.absent(),
                Value<String> commonFrequencies = const Value.absent(),
                Value<bool> isControlled = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationsTableCompanion(
                id: id,
                genericName: genericName,
                localBrandNames: localBrandNames,
                drugClass: drugClass,
                typicalDoseRange: typicalDoseRange,
                commonFrequencies: commonFrequencies,
                isControlled: isControlled,
                isCustom: isCustom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String genericName,
                Value<String> localBrandNames = const Value.absent(),
                Value<String> drugClass = const Value.absent(),
                Value<String> typicalDoseRange = const Value.absent(),
                Value<String> commonFrequencies = const Value.absent(),
                Value<bool> isControlled = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationsTableCompanion.insert(
                id: id,
                genericName: genericName,
                localBrandNames: localBrandNames,
                drugClass: drugClass,
                typicalDoseRange: typicalDoseRange,
                commonFrequencies: commonFrequencies,
                isControlled: isControlled,
                isCustom: isCustom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({medicationHistoryTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (medicationHistoryTableRefs) db.medicationHistoryTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (medicationHistoryTableRefs)
                    await $_getPrefetchedData<
                      Medication,
                      $MedicationsTableTable,
                      MedicationHistory
                    >(
                      currentTable: table,
                      referencedTable: $$MedicationsTableTableReferences
                          ._medicationHistoryTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MedicationsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).medicationHistoryTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.medicationId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MedicationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTableTable,
      Medication,
      $$MedicationsTableTableFilterComposer,
      $$MedicationsTableTableOrderingComposer,
      $$MedicationsTableTableAnnotationComposer,
      $$MedicationsTableTableCreateCompanionBuilder,
      $$MedicationsTableTableUpdateCompanionBuilder,
      (Medication, $$MedicationsTableTableReferences),
      Medication,
      PrefetchHooks Function({bool medicationHistoryTableRefs})
    >;
typedef $$PrescriptionsTableTableCreateCompanionBuilder =
    PrescriptionsTableCompanion Function({
      required String id,
      required String patientId,
      Value<String?> sessionId,
      required DateTime issuedDate,
      Value<String> language,
      Value<int> printCount,
      Value<DateTime?> lastPrintedAt,
      Value<String> notes,
      Value<bool> isVoid,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$PrescriptionsTableTableUpdateCompanionBuilder =
    PrescriptionsTableCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String?> sessionId,
      Value<DateTime> issuedDate,
      Value<String> language,
      Value<int> printCount,
      Value<DateTime?> lastPrintedAt,
      Value<String> notes,
      Value<bool> isVoid,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PrescriptionsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $PrescriptionsTableTable, Prescription> {
  $$PrescriptionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias(
        $_aliasNameGenerator(
          db.prescriptionsTable.patientId,
          db.patientsTable.id,
        ),
      );

  $$PatientsTableTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableTableManager(
      $_db,
      $_db.patientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SessionsTableTable _sessionIdTable(_$AppDatabase db) =>
      db.sessionsTable.createAlias(
        $_aliasNameGenerator(
          db.prescriptionsTable.sessionId,
          db.sessionsTable.id,
        ),
      );

  $$SessionsTableTableProcessedTableManager? get sessionId {
    final $_column = $_itemColumn<String>('session_id');
    if ($_column == null) return null;
    final manager = $$SessionsTableTableTableManager(
      $_db,
      $_db.sessionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PrescriptionItemsTableTable,
    List<PrescriptionItem>
  >
  _prescriptionItemsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.prescriptionItemsTable,
        aliasName: $_aliasNameGenerator(
          db.prescriptionsTable.id,
          db.prescriptionItemsTable.prescriptionId,
        ),
      );

  $$PrescriptionItemsTableTableProcessedTableManager
  get prescriptionItemsTableRefs {
    final manager = $$PrescriptionItemsTableTableTableManager(
      $_db,
      $_db.prescriptionItemsTable,
    ).filter((f) => f.prescriptionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _prescriptionItemsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicationHistoryTableTable,
    List<MedicationHistory>
  >
  _medicationHistoryTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationHistoryTable,
        aliasName: $_aliasNameGenerator(
          db.prescriptionsTable.id,
          db.medicationHistoryTable.linkedPrescriptionId,
        ),
      );

  $$MedicationHistoryTableTableProcessedTableManager
  get medicationHistoryTableRefs {
    final manager =
        $$MedicationHistoryTableTableTableManager(
          $_db,
          $_db.medicationHistoryTable,
        ).filter(
          (f) =>
              f.linkedPrescriptionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _medicationHistoryTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PrescriptionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionsTableTable> {
  $$PrescriptionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get printCount => $composableBuilder(
    column: $table.printCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPrintedAt => $composableBuilder(
    column: $table.lastPrintedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVoid => $composableBuilder(
    column: $table.isVoid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableFilterComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableFilterComposer get sessionId {
    final $$SessionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableFilterComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> prescriptionItemsTableRefs(
    Expression<bool> Function($$PrescriptionItemsTableTableFilterComposer f) f,
  ) {
    final $$PrescriptionItemsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.prescriptionItemsTable,
          getReferencedColumn: (t) => t.prescriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionItemsTableTableFilterComposer(
                $db: $db,
                $table: $db.prescriptionItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> medicationHistoryTableRefs(
    Expression<bool> Function($$MedicationHistoryTableTableFilterComposer f) f,
  ) {
    final $$MedicationHistoryTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.linkedPrescriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableFilterComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PrescriptionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionsTableTable> {
  $$PrescriptionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get printCount => $composableBuilder(
    column: $table.printCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPrintedAt => $composableBuilder(
    column: $table.lastPrintedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVoid => $composableBuilder(
    column: $table.isVoid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableOrderingComposer get sessionId {
    final $$SessionsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableOrderingComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PrescriptionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionsTableTable> {
  $$PrescriptionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<int> get printCount => $composableBuilder(
    column: $table.printCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPrintedAt => $composableBuilder(
    column: $table.lastPrintedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isVoid =>
      $composableBuilder(column: $table.isVoid, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableTableAnnotationComposer get sessionId {
    final $$SessionsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> prescriptionItemsTableRefs<T extends Object>(
    Expression<T> Function($$PrescriptionItemsTableTableAnnotationComposer a) f,
  ) {
    final $$PrescriptionItemsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.prescriptionItemsTable,
          getReferencedColumn: (t) => t.prescriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionItemsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.prescriptionItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> medicationHistoryTableRefs<T extends Object>(
    Expression<T> Function($$MedicationHistoryTableTableAnnotationComposer a) f,
  ) {
    final $$MedicationHistoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationHistoryTable,
          getReferencedColumn: (t) => t.linkedPrescriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationHistoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PrescriptionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrescriptionsTableTable,
          Prescription,
          $$PrescriptionsTableTableFilterComposer,
          $$PrescriptionsTableTableOrderingComposer,
          $$PrescriptionsTableTableAnnotationComposer,
          $$PrescriptionsTableTableCreateCompanionBuilder,
          $$PrescriptionsTableTableUpdateCompanionBuilder,
          (Prescription, $$PrescriptionsTableTableReferences),
          Prescription,
          PrefetchHooks Function({
            bool patientId,
            bool sessionId,
            bool prescriptionItemsTableRefs,
            bool medicationHistoryTableRefs,
          })
        > {
  $$PrescriptionsTableTableTableManager(
    _$AppDatabase db,
    $PrescriptionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<DateTime> issuedDate = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<int> printCount = const Value.absent(),
                Value<DateTime?> lastPrintedAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isVoid = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsTableCompanion(
                id: id,
                patientId: patientId,
                sessionId: sessionId,
                issuedDate: issuedDate,
                language: language,
                printCount: printCount,
                lastPrintedAt: lastPrintedAt,
                notes: notes,
                isVoid: isVoid,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                Value<String?> sessionId = const Value.absent(),
                required DateTime issuedDate,
                Value<String> language = const Value.absent(),
                Value<int> printCount = const Value.absent(),
                Value<DateTime?> lastPrintedAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isVoid = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsTableCompanion.insert(
                id: id,
                patientId: patientId,
                sessionId: sessionId,
                issuedDate: issuedDate,
                language: language,
                printCount: printCount,
                lastPrintedAt: lastPrintedAt,
                notes: notes,
                isVoid: isVoid,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PrescriptionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                patientId = false,
                sessionId = false,
                prescriptionItemsTableRefs = false,
                medicationHistoryTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (prescriptionItemsTableRefs) db.prescriptionItemsTable,
                    if (medicationHistoryTableRefs) db.medicationHistoryTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$PrescriptionsTableTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$PrescriptionsTableTableReferences
                                            ._patientIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable:
                                        $$PrescriptionsTableTableReferences
                                            ._sessionIdTable(db),
                                    referencedColumn:
                                        $$PrescriptionsTableTableReferences
                                            ._sessionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (prescriptionItemsTableRefs)
                        await $_getPrefetchedData<
                          Prescription,
                          $PrescriptionsTableTable,
                          PrescriptionItem
                        >(
                          currentTable: table,
                          referencedTable: $$PrescriptionsTableTableReferences
                              ._prescriptionItemsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PrescriptionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).prescriptionItemsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.prescriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (medicationHistoryTableRefs)
                        await $_getPrefetchedData<
                          Prescription,
                          $PrescriptionsTableTable,
                          MedicationHistory
                        >(
                          currentTable: table,
                          referencedTable: $$PrescriptionsTableTableReferences
                              ._medicationHistoryTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PrescriptionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationHistoryTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.linkedPrescriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PrescriptionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrescriptionsTableTable,
      Prescription,
      $$PrescriptionsTableTableFilterComposer,
      $$PrescriptionsTableTableOrderingComposer,
      $$PrescriptionsTableTableAnnotationComposer,
      $$PrescriptionsTableTableCreateCompanionBuilder,
      $$PrescriptionsTableTableUpdateCompanionBuilder,
      (Prescription, $$PrescriptionsTableTableReferences),
      Prescription,
      PrefetchHooks Function({
        bool patientId,
        bool sessionId,
        bool prescriptionItemsTableRefs,
        bool medicationHistoryTableRefs,
      })
    >;
typedef $$PrescriptionItemsTableTableCreateCompanionBuilder =
    PrescriptionItemsTableCompanion Function({
      required String id,
      required String prescriptionId,
      required String medicationId,
      Value<String> brandPreference,
      Value<String> dose,
      Value<String> frequency,
      Value<int> durationDays,
      Value<String> quantity,
      Value<String> instructions,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$PrescriptionItemsTableTableUpdateCompanionBuilder =
    PrescriptionItemsTableCompanion Function({
      Value<String> id,
      Value<String> prescriptionId,
      Value<String> medicationId,
      Value<String> brandPreference,
      Value<String> dose,
      Value<String> frequency,
      Value<int> durationDays,
      Value<String> quantity,
      Value<String> instructions,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$PrescriptionItemsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PrescriptionItemsTableTable,
          PrescriptionItem
        > {
  $$PrescriptionItemsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PrescriptionsTableTable _prescriptionIdTable(_$AppDatabase db) =>
      db.prescriptionsTable.createAlias(
        $_aliasNameGenerator(
          db.prescriptionItemsTable.prescriptionId,
          db.prescriptionsTable.id,
        ),
      );

  $$PrescriptionsTableTableProcessedTableManager get prescriptionId {
    final $_column = $_itemColumn<String>('prescription_id')!;

    final manager = $$PrescriptionsTableTableTableManager(
      $_db,
      $_db.prescriptionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_prescriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PrescriptionItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTableTable> {
  $$PrescriptionItemsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandPreference => $composableBuilder(
    column: $table.brandPreference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$PrescriptionsTableTableFilterComposer get prescriptionId {
    final $$PrescriptionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prescriptionId,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableFilterComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PrescriptionItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTableTable> {
  $$PrescriptionItemsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandPreference => $composableBuilder(
    column: $table.brandPreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$PrescriptionsTableTableOrderingComposer get prescriptionId {
    final $$PrescriptionsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.prescriptionId,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableOrderingComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PrescriptionItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionItemsTableTable> {
  $$PrescriptionItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandPreference => $composableBuilder(
    column: $table.brandPreference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$PrescriptionsTableTableAnnotationComposer get prescriptionId {
    final $$PrescriptionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.prescriptionId,
          referencedTable: $db.prescriptionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.prescriptionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PrescriptionItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrescriptionItemsTableTable,
          PrescriptionItem,
          $$PrescriptionItemsTableTableFilterComposer,
          $$PrescriptionItemsTableTableOrderingComposer,
          $$PrescriptionItemsTableTableAnnotationComposer,
          $$PrescriptionItemsTableTableCreateCompanionBuilder,
          $$PrescriptionItemsTableTableUpdateCompanionBuilder,
          (PrescriptionItem, $$PrescriptionItemsTableTableReferences),
          PrescriptionItem,
          PrefetchHooks Function({bool prescriptionId})
        > {
  $$PrescriptionItemsTableTableTableManager(
    _$AppDatabase db,
    $PrescriptionItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionItemsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PrescriptionItemsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PrescriptionItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> prescriptionId = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String> brandPreference = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> durationDays = const Value.absent(),
                Value<String> quantity = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionItemsTableCompanion(
                id: id,
                prescriptionId: prescriptionId,
                medicationId: medicationId,
                brandPreference: brandPreference,
                dose: dose,
                frequency: frequency,
                durationDays: durationDays,
                quantity: quantity,
                instructions: instructions,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String prescriptionId,
                required String medicationId,
                Value<String> brandPreference = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> durationDays = const Value.absent(),
                Value<String> quantity = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionItemsTableCompanion.insert(
                id: id,
                prescriptionId: prescriptionId,
                medicationId: medicationId,
                brandPreference: brandPreference,
                dose: dose,
                frequency: frequency,
                durationDays: durationDays,
                quantity: quantity,
                instructions: instructions,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PrescriptionItemsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({prescriptionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (prescriptionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.prescriptionId,
                                referencedTable:
                                    $$PrescriptionItemsTableTableReferences
                                        ._prescriptionIdTable(db),
                                referencedColumn:
                                    $$PrescriptionItemsTableTableReferences
                                        ._prescriptionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PrescriptionItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrescriptionItemsTableTable,
      PrescriptionItem,
      $$PrescriptionItemsTableTableFilterComposer,
      $$PrescriptionItemsTableTableOrderingComposer,
      $$PrescriptionItemsTableTableAnnotationComposer,
      $$PrescriptionItemsTableTableCreateCompanionBuilder,
      $$PrescriptionItemsTableTableUpdateCompanionBuilder,
      (PrescriptionItem, $$PrescriptionItemsTableTableReferences),
      PrescriptionItem,
      PrefetchHooks Function({bool prescriptionId})
    >;
typedef $$MedicationHistoryTableTableCreateCompanionBuilder =
    MedicationHistoryTableCompanion Function({
      required String id,
      required String patientId,
      required String medicationId,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<String> maxDoseReached,
      Value<String> reasonForStopping,
      Value<String> sideEffectsNoted,
      Value<int?> responseRating,
      Value<String?> linkedPrescriptionId,
      Value<String> notes,
      Value<int> rowid,
    });
typedef $$MedicationHistoryTableTableUpdateCompanionBuilder =
    MedicationHistoryTableCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String> medicationId,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> maxDoseReached,
      Value<String> reasonForStopping,
      Value<String> sideEffectsNoted,
      Value<int?> responseRating,
      Value<String?> linkedPrescriptionId,
      Value<String> notes,
      Value<int> rowid,
    });

final class $$MedicationHistoryTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicationHistoryTableTable,
          MedicationHistory
        > {
  $$MedicationHistoryTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTableTable _patientIdTable(_$AppDatabase db) =>
      db.patientsTable.createAlias(
        $_aliasNameGenerator(
          db.medicationHistoryTable.patientId,
          db.patientsTable.id,
        ),
      );

  $$PatientsTableTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableTableManager(
      $_db,
      $_db.patientsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MedicationsTableTable _medicationIdTable(_$AppDatabase db) =>
      db.medicationsTable.createAlias(
        $_aliasNameGenerator(
          db.medicationHistoryTable.medicationId,
          db.medicationsTable.id,
        ),
      );

  $$MedicationsTableTableProcessedTableManager get medicationId {
    final $_column = $_itemColumn<String>('medication_id')!;

    final manager = $$MedicationsTableTableTableManager(
      $_db,
      $_db.medicationsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PrescriptionsTableTable _linkedPrescriptionIdTable(
    _$AppDatabase db,
  ) => db.prescriptionsTable.createAlias(
    $_aliasNameGenerator(
      db.medicationHistoryTable.linkedPrescriptionId,
      db.prescriptionsTable.id,
    ),
  );

  $$PrescriptionsTableTableProcessedTableManager? get linkedPrescriptionId {
    final $_column = $_itemColumn<String>('linked_prescription_id');
    if ($_column == null) return null;
    final manager = $$PrescriptionsTableTableTableManager(
      $_db,
      $_db.prescriptionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _linkedPrescriptionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicationHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationHistoryTableTable> {
  $$MedicationHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maxDoseReached => $composableBuilder(
    column: $table.maxDoseReached,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reasonForStopping => $composableBuilder(
    column: $table.reasonForStopping,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sideEffectsNoted => $composableBuilder(
    column: $table.sideEffectsNoted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseRating => $composableBuilder(
    column: $table.responseRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableTableFilterComposer get patientId {
    final $$PatientsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableFilterComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableTableFilterComposer get medicationId {
    final $$MedicationsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medicationsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableTableFilterComposer(
            $db: $db,
            $table: $db.medicationsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PrescriptionsTableTableFilterComposer get linkedPrescriptionId {
    final $$PrescriptionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedPrescriptionId,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableFilterComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationHistoryTableTable> {
  $$MedicationHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maxDoseReached => $composableBuilder(
    column: $table.maxDoseReached,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reasonForStopping => $composableBuilder(
    column: $table.reasonForStopping,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sideEffectsNoted => $composableBuilder(
    column: $table.sideEffectsNoted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseRating => $composableBuilder(
    column: $table.responseRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableTableOrderingComposer get patientId {
    final $$PatientsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableOrderingComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableTableOrderingComposer get medicationId {
    final $$MedicationsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medicationsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableTableOrderingComposer(
            $db: $db,
            $table: $db.medicationsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PrescriptionsTableTableOrderingComposer get linkedPrescriptionId {
    final $$PrescriptionsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedPrescriptionId,
      referencedTable: $db.prescriptionsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PrescriptionsTableTableOrderingComposer(
            $db: $db,
            $table: $db.prescriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationHistoryTableTable> {
  $$MedicationHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get maxDoseReached => $composableBuilder(
    column: $table.maxDoseReached,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reasonForStopping => $composableBuilder(
    column: $table.reasonForStopping,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sideEffectsNoted => $composableBuilder(
    column: $table.sideEffectsNoted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseRating => $composableBuilder(
    column: $table.responseRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$PatientsTableTableAnnotationComposer get patientId {
    final $$PatientsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patientsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.patientsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationsTableTableAnnotationComposer get medicationId {
    final $$MedicationsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medicationsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.medicationsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PrescriptionsTableTableAnnotationComposer get linkedPrescriptionId {
    final $$PrescriptionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.linkedPrescriptionId,
          referencedTable: $db.prescriptionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PrescriptionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.prescriptionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MedicationHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationHistoryTableTable,
          MedicationHistory,
          $$MedicationHistoryTableTableFilterComposer,
          $$MedicationHistoryTableTableOrderingComposer,
          $$MedicationHistoryTableTableAnnotationComposer,
          $$MedicationHistoryTableTableCreateCompanionBuilder,
          $$MedicationHistoryTableTableUpdateCompanionBuilder,
          (MedicationHistory, $$MedicationHistoryTableTableReferences),
          MedicationHistory,
          PrefetchHooks Function({
            bool patientId,
            bool medicationId,
            bool linkedPrescriptionId,
          })
        > {
  $$MedicationHistoryTableTableTableManager(
    _$AppDatabase db,
    $MedicationHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationHistoryTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MedicationHistoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MedicationHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> maxDoseReached = const Value.absent(),
                Value<String> reasonForStopping = const Value.absent(),
                Value<String> sideEffectsNoted = const Value.absent(),
                Value<int?> responseRating = const Value.absent(),
                Value<String?> linkedPrescriptionId = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationHistoryTableCompanion(
                id: id,
                patientId: patientId,
                medicationId: medicationId,
                startDate: startDate,
                endDate: endDate,
                maxDoseReached: maxDoseReached,
                reasonForStopping: reasonForStopping,
                sideEffectsNoted: sideEffectsNoted,
                responseRating: responseRating,
                linkedPrescriptionId: linkedPrescriptionId,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String medicationId,
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> maxDoseReached = const Value.absent(),
                Value<String> reasonForStopping = const Value.absent(),
                Value<String> sideEffectsNoted = const Value.absent(),
                Value<int?> responseRating = const Value.absent(),
                Value<String?> linkedPrescriptionId = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationHistoryTableCompanion.insert(
                id: id,
                patientId: patientId,
                medicationId: medicationId,
                startDate: startDate,
                endDate: endDate,
                maxDoseReached: maxDoseReached,
                reasonForStopping: reasonForStopping,
                sideEffectsNoted: sideEffectsNoted,
                responseRating: responseRating,
                linkedPrescriptionId: linkedPrescriptionId,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicationHistoryTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                patientId = false,
                medicationId = false,
                linkedPrescriptionId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable:
                                        $$MedicationHistoryTableTableReferences
                                            ._patientIdTable(db),
                                    referencedColumn:
                                        $$MedicationHistoryTableTableReferences
                                            ._patientIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (medicationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.medicationId,
                                    referencedTable:
                                        $$MedicationHistoryTableTableReferences
                                            ._medicationIdTable(db),
                                    referencedColumn:
                                        $$MedicationHistoryTableTableReferences
                                            ._medicationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (linkedPrescriptionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.linkedPrescriptionId,
                                    referencedTable:
                                        $$MedicationHistoryTableTableReferences
                                            ._linkedPrescriptionIdTable(db),
                                    referencedColumn:
                                        $$MedicationHistoryTableTableReferences
                                            ._linkedPrescriptionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$MedicationHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationHistoryTableTable,
      MedicationHistory,
      $$MedicationHistoryTableTableFilterComposer,
      $$MedicationHistoryTableTableOrderingComposer,
      $$MedicationHistoryTableTableAnnotationComposer,
      $$MedicationHistoryTableTableCreateCompanionBuilder,
      $$MedicationHistoryTableTableUpdateCompanionBuilder,
      (MedicationHistory, $$MedicationHistoryTableTableReferences),
      MedicationHistory,
      PrefetchHooks Function({
        bool patientId,
        bool medicationId,
        bool linkedPrescriptionId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DoctorProfileTableTableTableManager get doctorProfileTable =>
      $$DoctorProfileTableTableTableManager(_db, _db.doctorProfileTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db, _db.patientsTable);
  $$SessionsTableTableTableManager get sessionsTable =>
      $$SessionsTableTableTableManager(_db, _db.sessionsTable);
  $$MedicationsTableTableTableManager get medicationsTable =>
      $$MedicationsTableTableTableManager(_db, _db.medicationsTable);
  $$PrescriptionsTableTableTableManager get prescriptionsTable =>
      $$PrescriptionsTableTableTableManager(_db, _db.prescriptionsTable);
  $$PrescriptionItemsTableTableTableManager get prescriptionItemsTable =>
      $$PrescriptionItemsTableTableTableManager(
        _db,
        _db.prescriptionItemsTable,
      );
  $$MedicationHistoryTableTableTableManager get medicationHistoryTable =>
      $$MedicationHistoryTableTableTableManager(
        _db,
        _db.medicationHistoryTable,
      );
}
