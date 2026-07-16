import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "TcKimlikNo" field.
  String? _tcKimlikNo;
  String get tcKimlikNo => _tcKimlikNo ?? '';
  bool hasTcKimlikNo() => _tcKimlikNo != null;

  // "Telefon" field.
  String? _telefon;
  String get telefon => _telefon ?? '';
  bool hasTelefon() => _telefon != null;

  // "Isim" field.
  String? _isim;
  String get isim => _isim ?? '';
  bool hasIsim() => _isim != null;

  // "Soyisim" field.
  String? _soyisim;
  String get soyisim => _soyisim ?? '';
  bool hasSoyisim() => _soyisim != null;

  // "Sifre" field.
  String? _sifre;
  String get sifre => _sifre ?? '';
  bool hasSifre() => _sifre != null;

  // "KanGrubu" field.
  String? _kanGrubu;
  String get kanGrubu => _kanGrubu ?? '';
  bool hasKanGrubu() => _kanGrubu != null;

  // "AcilDurumTelefonu" field.
  String? _acilDurumTelefonu;
  String get acilDurumTelefonu => _acilDurumTelefonu ?? '';
  bool hasAcilDurumTelefonu() => _acilDurumTelefonu != null;

  // "Lokasyon" field.
  LatLng? _lokasyon;
  LatLng? get lokasyon => _lokasyon;
  bool hasLokasyon() => _lokasyon != null;

  void _initializeFields() {
    _tcKimlikNo = snapshotData['TcKimlikNo'] as String?;
    _telefon = snapshotData['Telefon'] as String?;
    _isim = snapshotData['Isim'] as String?;
    _soyisim = snapshotData['Soyisim'] as String?;
    _sifre = snapshotData['Sifre'] as String?;
    _kanGrubu = snapshotData['KanGrubu'] as String?;
    _acilDurumTelefonu = snapshotData['AcilDurumTelefonu'] as String?;
    _lokasyon = snapshotData['Lokasyon'] as LatLng?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? tcKimlikNo,
  String? telefon,
  String? isim,
  String? soyisim,
  String? sifre,
  String? kanGrubu,
  String? acilDurumTelefonu,
  LatLng? lokasyon,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'TcKimlikNo': tcKimlikNo,
      'Telefon': telefon,
      'Isim': isim,
      'Soyisim': soyisim,
      'Sifre': sifre,
      'KanGrubu': kanGrubu,
      'AcilDurumTelefonu': acilDurumTelefonu,
      'Lokasyon': lokasyon,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.tcKimlikNo == e2?.tcKimlikNo &&
        e1?.telefon == e2?.telefon &&
        e1?.isim == e2?.isim &&
        e1?.soyisim == e2?.soyisim &&
        e1?.sifre == e2?.sifre &&
        e1?.kanGrubu == e2?.kanGrubu &&
        e1?.acilDurumTelefonu == e2?.acilDurumTelefonu &&
        e1?.lokasyon == e2?.lokasyon;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.tcKimlikNo,
        e?.telefon,
        e?.isim,
        e?.soyisim,
        e?.sifre,
        e?.kanGrubu,
        e?.acilDurumTelefonu,
        e?.lokasyon
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
