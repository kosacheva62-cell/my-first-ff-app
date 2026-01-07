import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AffirmationsRecord extends FirestoreRecord {
  AffirmationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "duration" field.
  int? _duration;
  int get duration => _duration ?? 0;
  bool hasDuration() => _duration != null;

  // "audio" field.
  String? _audio;
  String get audio => _audio ?? '';
  bool hasAudio() => _audio != null;

  // "user_reference" field.
  DocumentReference? _userReference;
  DocumentReference? get userReference => _userReference;
  bool hasUserReference() => _userReference != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _duration = castToType<int>(snapshotData['duration']);
    _audio = snapshotData['audio'] as String?;
    _userReference = snapshotData['user_reference'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('affirmations');

  static Stream<AffirmationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AffirmationsRecord.fromSnapshot(s));

  static Future<AffirmationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AffirmationsRecord.fromSnapshot(s));

  static AffirmationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AffirmationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AffirmationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AffirmationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AffirmationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AffirmationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAffirmationsRecordData({
  String? name,
  int? duration,
  String? audio,
  DocumentReference? userReference,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'duration': duration,
      'audio': audio,
      'user_reference': userReference,
    }.withoutNulls,
  );

  return firestoreData;
}

class AffirmationsRecordDocumentEquality
    implements Equality<AffirmationsRecord> {
  const AffirmationsRecordDocumentEquality();

  @override
  bool equals(AffirmationsRecord? e1, AffirmationsRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.duration == e2?.duration &&
        e1?.audio == e2?.audio &&
        e1?.userReference == e2?.userReference;
  }

  @override
  int hash(AffirmationsRecord? e) => const ListEquality()
      .hash([e?.name, e?.duration, e?.audio, e?.userReference]);

  @override
  bool isValidKey(Object? o) => o is AffirmationsRecord;
}
