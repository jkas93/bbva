import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionService {
  final CollectionReference _transactions = FirebaseFirestore.instance
      .collection('transactions');

  // Guardar una nueva transacción
  Future<void> addTransaction({
    required String amount,
    required String name,
    required String walletType,
    required String operationNumber,
  }) async {
    try {
      await _transactions.add({
        'amount':
            amount, // Guardamos como String "5.00" o double, usaré String por consistencia actual
        'name': name,
        'walletType': walletType,
        'operationNumber': operationNumber,
        'timestamp': FieldValue.serverTimestamp(),
        'type':
            'expense', // 'expense' or 'income', assuming expense for this flow
      });
    } catch (e) {
      // En una app real, manejaríamos el error (reintentar, offline support, etc)
    }
  }

  // Obtener flujo de transacciones ordenadas por fecha
  Stream<QuerySnapshot> getTransactions() {
    return _transactions.orderBy('timestamp', descending: true).snapshots();
  }
}
