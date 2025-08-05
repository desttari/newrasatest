// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_register_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserRegisterParamsImpl _$$UserRegisterParamsImplFromJson(
        Map<String, dynamic> json) =>
    _$UserRegisterParamsImpl(
      uid: json['uid'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      fullName: json['full_name'] as String?,
      mobileNumber: json['mobile_number'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      gender: json['gender'] as String?,
      riwayatMedik: json['riwayat_medik'] as String?,
      riwayatPendidikan: json['riwayat_pendidikan'] as String?,
      tanggalPraktek: json['tanggal_praktek'] as String?,
      jamPraktek: json['jam_praktek'] as String?,
    );

Map<String, dynamic> _$$UserRegisterParamsImplToJson(
        _$UserRegisterParamsImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'role': instance.role,
      'full_name': instance.fullName,
      'mobile_number': instance.mobileNumber,
      'date_of_birth': instance.dateOfBirth,
      'gender': instance.gender,
      'riwayat_medik': instance.riwayatMedik,
      'riwayat_pendidikan': instance.riwayatPendidikan,
      'tanggal_praktek': instance.tanggalPraktek,
      'jam_praktek': instance.jamPraktek,
    };
