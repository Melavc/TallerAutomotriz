import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EgresosRecord extends FirestoreRecord {
  EgresosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "Monto" field.
  double? _monto;
  double get monto => _monto ?? 0.0;
  bool hasMonto() => _monto != null;

  // "Saldo_Pendiente" field.
  double? _saldoPendiente;
  double get saldoPendiente => _saldoPendiente ?? 0.0;
  bool hasSaldoPendiente() => _saldoPendiente != null;

  // "Cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "RegistradoPor" field.
  DocumentReference? _registradoPor;
  DocumentReference? get registradoPor => _registradoPor;
  bool hasRegistradoPor() => _registradoPor != null;

  // "MetodoPago" field.
  String? _metodoPago;
  String get metodoPago => _metodoPago ?? '';
  bool hasMetodoPago() => _metodoPago != null;

  void _initializeFields() {
    _descripcion = snapshotData['Descripcion'] as String?;
    _monto = castToType<double>(snapshotData['Monto']);
    _saldoPendiente = castToType<double>(snapshotData['Saldo_Pendiente']);
    _cantidad = castToType<int>(snapshotData['Cantidad']);
    _registradoPor = snapshotData['RegistradoPor'] as DocumentReference?;
    _metodoPago = snapshotData['MetodoPago'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Egresos');

  static Stream<EgresosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EgresosRecord.fromSnapshot(s));

  static Future<EgresosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EgresosRecord.fromSnapshot(s));

  static EgresosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EgresosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EgresosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EgresosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EgresosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EgresosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEgresosRecordData({
  String? descripcion,
  double? monto,
  double? saldoPendiente,
  int? cantidad,
  DocumentReference? registradoPor,
  String? metodoPago,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Descripcion': descripcion,
      'Monto': monto,
      'Saldo_Pendiente': saldoPendiente,
      'Cantidad': cantidad,
      'RegistradoPor': registradoPor,
      'MetodoPago': metodoPago,
    }.withoutNulls,
  );

  return firestoreData;
}

class EgresosRecordDocumentEquality implements Equality<EgresosRecord> {
  const EgresosRecordDocumentEquality();

  @override
  bool equals(EgresosRecord? e1, EgresosRecord? e2) {
    return e1?.descripcion == e2?.descripcion &&
        e1?.monto == e2?.monto &&
        e1?.saldoPendiente == e2?.saldoPendiente &&
        e1?.cantidad == e2?.cantidad &&
        e1?.registradoPor == e2?.registradoPor &&
        e1?.metodoPago == e2?.metodoPago;
  }

  @override
  int hash(EgresosRecord? e) => const ListEquality().hash([
        e?.descripcion,
        e?.monto,
        e?.saldoPendiente,
        e?.cantidad,
        e?.registradoPor,
        e?.metodoPago
      ]);

  @override
  bool isValidKey(Object? o) => o is EgresosRecord;
}
