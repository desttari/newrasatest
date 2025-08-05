// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_preview_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatPreviewModelImpl _$$ChatPreviewModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatPreviewModelImpl(
      uid: json['uid'] as String?,
      fullName: json['full_name'] as String?,
      lastMessage: json['last_message'] as String?,
      lastMessageTime: json['last_message_time'] as String?,
      isUnread: json['is_unread'] as bool?,
    );

Map<String, dynamic> _$$ChatPreviewModelImplToJson(
        _$ChatPreviewModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'full_name': instance.fullName,
      'last_message': instance.lastMessage,
      'last_message_time': instance.lastMessageTime,
      'is_unread': instance.isUnread,
    };
