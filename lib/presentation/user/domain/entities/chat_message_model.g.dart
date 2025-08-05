// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatMessageModelImpl _$$ChatMessageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageModelImpl(
      senderId: json['sender_id'] as String?,
      message: json['message'] as String?,
      createdAt: timestampFromJson(json['created_at']),
      isRead: json['is_read'] as bool?,
    );

Map<String, dynamic> _$$ChatMessageModelImplToJson(
        _$ChatMessageModelImpl instance) =>
    <String, dynamic>{
      'sender_id': instance.senderId,
      'message': instance.message,
      'created_at': timestampToJson(instance.createdAt),
      'is_read': instance.isRead,
    };
