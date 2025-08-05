import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_register_params.freezed.dart';
part 'user_register_params.g.dart';

@freezed
class UserRegisterParams with _$UserRegisterParams {
  const factory UserRegisterParams({
    @JsonKey(name: 'uid') String? uid,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'role')
    String? role, // 'user' | 'teman_curhat' | 'tenaga_ahli'
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'mobile_number') String? mobileNumber,
    @JsonKey(name: 'date_of_birth') String? dateOfBirth,
    @JsonKey(name: 'gender') String? gender,
    @JsonKey(name: 'riwayat_medik') String? riwayatMedik,
    @JsonKey(name: 'riwayat_pendidikan') String? riwayatPendidikan,
    @JsonKey(name: 'tanggal_praktek') String? tanggalPraktek,
    @JsonKey(name: 'jam_praktek') String? jamPraktek,
  }) = _UserRegisterParams;

  factory UserRegisterParams.fromJson(Map<String, dynamic> json) =>
      _$UserRegisterParamsFromJson(json);
}
