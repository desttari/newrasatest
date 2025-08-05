import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_preview_model.freezed.dart';
part 'chat_preview_model.g.dart';

@freezed
class ChatPreviewModel with _$ChatPreviewModel {
  const factory ChatPreviewModel({
    @JsonKey(name: 'uid') String? uid,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'last_message') String? lastMessage,
    @JsonKey(name: 'last_message_time') String? lastMessageTime,
    @JsonKey(name: 'is_unread')
    bool? isUnread, // true → belum dibaca, false → sudah
  }) = _ChatPreviewModel;

  factory ChatPreviewModel.fromJson(Map<String, dynamic> json) =>
      _$ChatPreviewModelFromJson(json);
}
