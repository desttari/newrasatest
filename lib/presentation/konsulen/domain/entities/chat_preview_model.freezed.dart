// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_preview_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChatPreviewModel _$ChatPreviewModelFromJson(Map<String, dynamic> json) {
  return _ChatPreviewModel.fromJson(json);
}

/// @nodoc
mixin _$ChatPreviewModel {
  @JsonKey(name: 'uid')
  String? get uid => throw _privateConstructorUsedError;
  @JsonKey(name: 'full_name')
  String? get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_message')
  String? get lastMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_message_time')
  String? get lastMessageTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_unread')
  bool? get isUnread => throw _privateConstructorUsedError;

  /// Serializes this ChatPreviewModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatPreviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatPreviewModelCopyWith<ChatPreviewModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatPreviewModelCopyWith<$Res> {
  factory $ChatPreviewModelCopyWith(
          ChatPreviewModel value, $Res Function(ChatPreviewModel) then) =
      _$ChatPreviewModelCopyWithImpl<$Res, ChatPreviewModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'uid') String? uid,
      @JsonKey(name: 'full_name') String? fullName,
      @JsonKey(name: 'last_message') String? lastMessage,
      @JsonKey(name: 'last_message_time') String? lastMessageTime,
      @JsonKey(name: 'is_unread') bool? isUnread});
}

/// @nodoc
class _$ChatPreviewModelCopyWithImpl<$Res, $Val extends ChatPreviewModel>
    implements $ChatPreviewModelCopyWith<$Res> {
  _$ChatPreviewModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatPreviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? fullName = freezed,
    Object? lastMessage = freezed,
    Object? lastMessageTime = freezed,
    Object? isUnread = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessage: freezed == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageTime: freezed == lastMessageTime
          ? _value.lastMessageTime
          : lastMessageTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isUnread: freezed == isUnread
          ? _value.isUnread
          : isUnread // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatPreviewModelImplCopyWith<$Res>
    implements $ChatPreviewModelCopyWith<$Res> {
  factory _$$ChatPreviewModelImplCopyWith(_$ChatPreviewModelImpl value,
          $Res Function(_$ChatPreviewModelImpl) then) =
      __$$ChatPreviewModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'uid') String? uid,
      @JsonKey(name: 'full_name') String? fullName,
      @JsonKey(name: 'last_message') String? lastMessage,
      @JsonKey(name: 'last_message_time') String? lastMessageTime,
      @JsonKey(name: 'is_unread') bool? isUnread});
}

/// @nodoc
class __$$ChatPreviewModelImplCopyWithImpl<$Res>
    extends _$ChatPreviewModelCopyWithImpl<$Res, _$ChatPreviewModelImpl>
    implements _$$ChatPreviewModelImplCopyWith<$Res> {
  __$$ChatPreviewModelImplCopyWithImpl(_$ChatPreviewModelImpl _value,
      $Res Function(_$ChatPreviewModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatPreviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? fullName = freezed,
    Object? lastMessage = freezed,
    Object? lastMessageTime = freezed,
    Object? isUnread = freezed,
  }) {
    return _then(_$ChatPreviewModelImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessage: freezed == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageTime: freezed == lastMessageTime
          ? _value.lastMessageTime
          : lastMessageTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isUnread: freezed == isUnread
          ? _value.isUnread
          : isUnread // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatPreviewModelImpl implements _ChatPreviewModel {
  const _$ChatPreviewModelImpl(
      {@JsonKey(name: 'uid') this.uid,
      @JsonKey(name: 'full_name') this.fullName,
      @JsonKey(name: 'last_message') this.lastMessage,
      @JsonKey(name: 'last_message_time') this.lastMessageTime,
      @JsonKey(name: 'is_unread') this.isUnread});

  factory _$ChatPreviewModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatPreviewModelImplFromJson(json);

  @override
  @JsonKey(name: 'uid')
  final String? uid;
  @override
  @JsonKey(name: 'full_name')
  final String? fullName;
  @override
  @JsonKey(name: 'last_message')
  final String? lastMessage;
  @override
  @JsonKey(name: 'last_message_time')
  final String? lastMessageTime;
  @override
  @JsonKey(name: 'is_unread')
  final bool? isUnread;

  @override
  String toString() {
    return 'ChatPreviewModel(uid: $uid, fullName: $fullName, lastMessage: $lastMessage, lastMessageTime: $lastMessageTime, isUnread: $isUnread)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatPreviewModelImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.lastMessage, lastMessage) ||
                other.lastMessage == lastMessage) &&
            (identical(other.lastMessageTime, lastMessageTime) ||
                other.lastMessageTime == lastMessageTime) &&
            (identical(other.isUnread, isUnread) ||
                other.isUnread == isUnread));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, uid, fullName, lastMessage, lastMessageTime, isUnread);

  /// Create a copy of ChatPreviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatPreviewModelImplCopyWith<_$ChatPreviewModelImpl> get copyWith =>
      __$$ChatPreviewModelImplCopyWithImpl<_$ChatPreviewModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatPreviewModelImplToJson(
      this,
    );
  }
}

abstract class _ChatPreviewModel implements ChatPreviewModel {
  const factory _ChatPreviewModel(
          {@JsonKey(name: 'uid') final String? uid,
          @JsonKey(name: 'full_name') final String? fullName,
          @JsonKey(name: 'last_message') final String? lastMessage,
          @JsonKey(name: 'last_message_time') final String? lastMessageTime,
          @JsonKey(name: 'is_unread') final bool? isUnread}) =
      _$ChatPreviewModelImpl;

  factory _ChatPreviewModel.fromJson(Map<String, dynamic> json) =
      _$ChatPreviewModelImpl.fromJson;

  @override
  @JsonKey(name: 'uid')
  String? get uid;
  @override
  @JsonKey(name: 'full_name')
  String? get fullName;
  @override
  @JsonKey(name: 'last_message')
  String? get lastMessage;
  @override
  @JsonKey(name: 'last_message_time')
  String? get lastMessageTime;
  @override
  @JsonKey(name: 'is_unread')
  bool? get isUnread;

  /// Create a copy of ChatPreviewModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatPreviewModelImplCopyWith<_$ChatPreviewModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
