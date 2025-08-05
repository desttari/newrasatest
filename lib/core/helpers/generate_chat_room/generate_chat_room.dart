String generateChatRoomId(String user1Id, String user2Id) {
  final sortedIds = [user1Id, user2Id]..sort(); // ascending
  return '${sortedIds[0]}_${sortedIds[1]}';
}
