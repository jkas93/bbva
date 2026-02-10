import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ContactService {
  CollectionReference get _contactsCollection =>
      FirebaseFirestore.instance.collection('contacts');

  // Guardar contacto
  Future<void> saveContact(String phone, String name) async {
    try {
      if (kIsWeb) {
        print('[WEB MOCK] Saving contact: $name ($phone)');
        return; // Mock success on web
      }
      await _contactsCollection.doc(phone).set({
        'name': name,
        'phone': phone,
        'updated_at': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error saving contact: $e');
      rethrow;
    }
  }

  // Obtener nombre del contacto
  Future<String?> getContactName(String phone) async {
    try {
      if (kIsWeb) {
        print('[WEB MOCK] Getting contact for: $phone');
        return "Usuario Prueba Web"; // Mock data on web
      }
      DocumentSnapshot doc = await _contactsCollection.doc(phone).get();
      if (doc.exists) {
        return doc.get('name') as String?;
      }
      return null;
    } catch (e) {
      print('Error getting contact: $e');
      return null;
    }
  }
}
