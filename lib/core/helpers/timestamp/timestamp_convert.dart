import 'package:cloud_firestore/cloud_firestore.dart';

Timestamp? timestampFromJson(dynamic value) {
  if (value is Timestamp) return value;
  if (value is String) return Timestamp.fromDate(DateTime.parse(value));
  return null;
}

dynamic timestampToJson(Timestamp? timestamp) {
  return timestamp;
}
