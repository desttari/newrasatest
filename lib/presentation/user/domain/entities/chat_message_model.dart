import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rasa_app/core/helpers/timestamp/timestamp_convert.dart';

part 'chat_message_model.freezed.dart';
part 'chat_message_model.g.dart';

@freezed
class ChatMessageModel with _$ChatMessageModel {
  const factory ChatMessageModel({
    @JsonKey(name: 'sender_id') String? senderId,
    @JsonKey(name: 'message') String? message,
    @JsonKey(
      name: 'created_at',
      fromJson: timestampFromJson,
      toJson: timestampToJson,
    )
    Timestamp? createdAt,
    @JsonKey(name: 'is_read') bool? isRead,
  }) = _ChatMessageModel;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);
}
